import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../home/domain/entities/meal.dart';
import '../../../home/presentation/providers/dashboard_provider.dart';
import '../../application/usecases/upload_meal_image.dart';
import '../../domain/repositories/image_upload_repository.dart';
import '../../infrastructure/repositories/image_upload_repository_impl.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../../shared/analytics/analytics_service.dart';

class MealCapturePage extends ConsumerStatefulWidget {
  const MealCapturePage({super.key});

  @override
  ConsumerState<MealCapturePage> createState() => _MealCapturePageState();
}

class _MealCapturePageState extends ConsumerState<MealCapturePage>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _caloriesController = TextEditingController();
  final _proteinController = TextEditingController();
  final _carbsController = TextEditingController();
  final _fatController = TextEditingController();
  final _fiberController = TextEditingController();
  final _sugarController = TextEditingController();
  final _sodiumController = TextEditingController();
  
  MealType _selectedMealType = MealType.snack;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  
  final ImagePicker _imagePicker = ImagePicker();
  File? _selectedImage;
  double _uploadProgress = 0.0;
  bool _isUploading = false;
  String? _errorMessage;
  
  late UploadMealImage _uploadMealImage;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _animationController.forward();
    
    // Initialize use case
    final imageUploadRepository = ImageUploadRepositoryImpl();
    _uploadMealImage = UploadMealImage(imageUploadRepository);
  }

  @override
  void dispose() {
    _animationController.dispose();
    _nameController.dispose();
    _caloriesController.dispose();
    _proteinController.dispose();
    _carbsController.dispose();
    _fatController.dispose();
    _fiberController.dispose();
    _sugarController.dispose();
    _sodiumController.dispose();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: source,
        imageQuality: 85,
        maxWidth: 1920,
        maxHeight: 1920,
      );
      
      if (image != null) {
        setState(() {
          _selectedImage = File(image.path);
          _errorMessage = null;
        });
        await AnalyticsService.instance.capture(
          'meal_photo_selected',
          properties: {'source': source.name},
        );
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Failed to pick image: $e';
      });
    }
  }

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isUploading = true;
        _uploadProgress = 0.0;
        _errorMessage = null;
      });

      final authState = ref.read(authProvider);
      final userId = authState.user?.id;
      
      if (userId == null) {
        setState(() {
          _isUploading = false;
          _errorMessage = 'User not authenticated';
        });
        return;
      }

      String? imageUrl;
      
      // Upload image if selected
      if (_selectedImage != null) {
        final fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';
        
        final uploadResult = await _uploadMealImage(
          filePath: _selectedImage!.path,
          fileName: fileName,
          userId: userId,
          onProgress: (progress) {
            setState(() {
              _uploadProgress = progress;
            });
          },
        );
        
        uploadResult.fold(
          (failure) {
            setState(() {
              _isUploading = false;
              _errorMessage = failure.message;
            });
            return;
          },
          (url) {
            imageUrl = url;
          },
        );
        
        if (_errorMessage != null) return;
      }

      // Create meal entity
      final meal = Meal(
        id: '',
        userId: userId,
        date: DateTime.now(),
        mealType: _selectedMealType,
        name: _nameController.text.trim(),
        calories: int.parse(_caloriesController.text),
        proteinGrams: int.parse(_proteinController.text),
        carbsGrams: int.parse(_carbsController.text),
        fatGrams: int.parse(_fatController.text),
        fiberGrams: int.parse(_fiberController.text),
        sugarGrams: int.parse(_sugarController.text),
        sodiumMg: int.parse(_sodiumController.text),
        imageUrl: imageUrl,
      );

      await ref.read(dashboardProvider.notifier).addMeal(meal);
      
      if (mounted) {
        GoRouter.of(context).push('/meal-analysis');
      }
    }
  }

  void _retryUpload() {
    setState(() {
      _errorMessage = null;
    });
    _submit();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: theme.brightness == Brightness.light
                ? [
                    const Color(0xFF10B981).withOpacity(0.05),
                    const Color(0xFF6366F1).withOpacity(0.05),
                  ]
                : [
                    const Color(0xFF10B981).withOpacity(0.08),
                    const Color(0xFF6366F1).withOpacity(0.08),
                  ],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 120,
              floating: false,
              pinned: true,
              elevation: 0,
              backgroundColor: Colors.transparent,
              leading: Container(
                margin: const EdgeInsets.only(left: 12, top: 8),
                decoration: BoxDecoration(
                  color: theme.cardTheme.color,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_rounded),
                  onPressed: () => context.pop(),
                ),
              ),
              flexibleSpace: FlexibleSpaceBar(
                title: Text(
                  'Add Meal',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
              ),
            ),
            SliverToBoxAdapter(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Meal Type Selection
                        Text(
                          'Meal Type',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildMealTypeSelector(theme),
                        const SizedBox(height: 24),
                        
                        // Image Picker Section
                        Text(
                          'Meal Photo (Optional)',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildImagePickerSection(theme),
                        const SizedBox(height: 24),
                        
                        // Meal Name
                        TextFormField(
                          controller: _nameController,
                          style: theme.textTheme.bodyLarge,
                          decoration: InputDecoration(
                            labelText: 'Meal Name',
                            hintText: 'e.g., Grilled Chicken Salad',
                            prefixIcon: const Icon(Icons.restaurant_rounded),
                            filled: true,
                            fillColor: theme.brightness == Brightness.dark 
                                ? const Color(0xFF1E1E1E) 
                                : Colors.grey.shade50,
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Meal name is required';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        
                        // Calories
                        TextFormField(
                          controller: _caloriesController,
                          keyboardType: TextInputType.number,
                          style: theme.textTheme.bodyLarge,
                          decoration: InputDecoration(
                            labelText: 'Calories',
                            hintText: 'e.g., 450',
                            prefixIcon: const Icon(Icons.local_fire_department_rounded),
                            filled: true,
                            fillColor: theme.brightness == Brightness.dark 
                                ? const Color(0xFF1E1E1E) 
                                : Colors.grey.shade50,
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Calories are required';
                            }
                            if (int.tryParse(value) == null) {
                              return 'Please enter a valid number';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 24),
                        
                        // Macronutrients Section
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: theme.cardTheme.color,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: theme.colorScheme.onBackground.withOpacity(0.1),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Macronutrients',
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildMacroField(
                                      _proteinController,
                                      'Protein (g)',
                                      'e.g., 30',
                                      Icons.fitness_center_rounded,
                                      const Color(0xFF3B82F6),
                                      theme,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: _buildMacroField(
                                      _carbsController,
                                      'Carbs (g)',
                                      'e.g., 45',
                                      Icons.grain_rounded,
                                      const Color(0xFFF59E0B),
                                      theme,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildMacroField(
                                      _fatController,
                                      'Fat (g)',
                                      'e.g., 15',
                                      Icons.water_drop_rounded,
                                      const Color(0xFF8B5CF6),
                                      theme,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: _buildMacroField(
                                      _fiberController,
                                      'Fiber (g)',
                                      'e.g., 8',
                                      Icons.eco_rounded,
                                      const Color(0xFF10B981),
                                      theme,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildMacroField(
                                      _sugarController,
                                      'Sugar (g)',
                                      'e.g., 12',
                                      Icons.cake_rounded,
                                      const Color(0xFFEF4444),
                                      theme,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: _buildMacroField(
                                      _sodiumController,
                                      'Sodium (mg)',
                                      'e.g., 800',
                                      Icons.science_rounded,
                                      const Color(0xFF64748B),
                                      theme,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 32),
                        
                        // Submit Button
                        if (_isUploading) ...[
                          _buildUploadingState(theme),
                        ] else if (_errorMessage != null) ...[
                          _buildErrorState(theme),
                        ] else ...[
                          Container(
                            height: 64,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  theme.colorScheme.primary,
                                  theme.colorScheme.primary.withOpacity(0.8),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: theme.colorScheme.primary.withOpacity(0.3),
                                  blurRadius: 20,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                            ),
                            child: ElevatedButton.icon(
                              onPressed: _submit,
                              icon: const Icon(Icons.add_rounded, size: 28),
                              label: const Text(
                                'Add Meal',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.5,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shadowColor: Colors.transparent,
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMealTypeSelector(ThemeData theme) {
    return Row(
      children: MealType.values.map((type) {
        final isSelected = _selectedMealType == type;
        return Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                _selectedMealType = type;
              });
            },
            child: Container(
              margin: EdgeInsets.only(
                right: type != MealType.values.last ? 8 : 0,
              ),
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: isSelected 
                    ? theme.colorScheme.primary 
                    : theme.cardTheme.color,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected 
                      ? theme.colorScheme.primary 
                      : theme.colorScheme.onBackground.withOpacity(0.1),
                  width: isSelected ? 2 : 1,
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    _getMealTypeIcon(type),
                    color: isSelected ? Colors.white : theme.colorScheme.primary,
                    size: 24,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _formatMealType(type),
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: isSelected ? Colors.white : theme.colorScheme.onBackground,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildMacroField(
    TextEditingController controller,
    String label,
    String hint,
    IconData icon,
    Color color,
    ThemeData theme,
  ) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      style: theme.textTheme.bodyMedium,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, color: color, size: 20),
        filled: true,
        fillColor: theme.brightness == Brightness.dark 
            ? const Color(0xFF1E1E1E) 
            : Colors.grey.shade50,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Required';
        }
        if (int.tryParse(value) == null) {
          return 'Invalid';
        }
        return null;
      },
    );
  }

  IconData _getMealTypeIcon(MealType type) {
    switch (type) {
      case MealType.breakfast:
        return Icons.wb_sunny_rounded;
      case MealType.lunch:
        return Icons.lunch_dining_rounded;
      case MealType.dinner:
        return Icons.dinner_dining_rounded;
      case MealType.snack:
        return Icons.cookie_rounded;
    }
  }

  String _formatMealType(MealType type) {
    return type.name[0].toUpperCase() + type.name.substring(1);
  }

  Widget _buildImagePickerSection(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: theme.colorScheme.onBackground.withOpacity(0.1),
        ),
      ),
      child: Column(
        children: [
          if (_selectedImage != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.file(
                _selectedImage!,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pickImage(ImageSource.camera),
                    icon: const Icon(Icons.camera_alt_rounded),
                    label: const Text('Retake'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pickImage(ImageSource.gallery),
                    icon: const Icon(Icons.photo_library_rounded),
                    label: const Text('Gallery'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      setState(() {
                        _selectedImage = null;
                      });
                    },
                    icon: const Icon(Icons.delete_rounded),
                    label: const Text('Remove'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: theme.colorScheme.error,
                    ),
                  ),
                ),
              ],
            ),
          ] else ...[
            Container(
              height: 150,
              decoration: BoxDecoration(
                color: theme.colorScheme.onBackground.withOpacity(0.05),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: theme.colorScheme.onBackground.withOpacity(0.1),
                  style: BorderStyle.solid,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.add_photo_alternate_rounded,
                    size: 48,
                    color: theme.colorScheme.onBackground.withOpacity(0.3),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Add a photo of your meal',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onBackground.withOpacity(0.5),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pickImage(ImageSource.camera),
                    icon: const Icon(Icons.camera_alt_rounded),
                    label: const Text('Camera'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pickImage(ImageSource.gallery),
                    icon: const Icon(Icons.photo_library_rounded),
                    label: const Text('Gallery'),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildUploadingState(ThemeData theme) {
    return Container(
      height: 64,
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: theme.colorScheme.primary.withOpacity(0.3),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          LinearProgressIndicator(
            value: _uploadProgress,
            backgroundColor: theme.colorScheme.onBackground.withOpacity(0.1),
            valueColor: AlwaysStoppedAnimation<Color>(theme.colorScheme.primary),
          ),
          const SizedBox(height: 8),
          Text(
            'Uploading... ${(_uploadProgress * 100).toInt()}%',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onBackground.withOpacity(0.6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(ThemeData theme) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: theme.colorScheme.error.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: theme.colorScheme.error.withOpacity(0.3),
            ),
          ),
          child: Row(
            children: [
              Icon(
                Icons.error_outline_rounded,
                color: theme.colorScheme.error,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  _errorMessage ?? 'An error occurred',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.error,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _retryUpload,
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Retry'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {
                  setState(() {
                    _errorMessage = null;
                  });
                },
                icon: const Icon(Icons.close_rounded),
                label: const Text('Cancel'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
