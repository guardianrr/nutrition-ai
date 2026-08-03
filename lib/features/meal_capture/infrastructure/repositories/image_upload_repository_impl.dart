import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:image/image.dart' as img;
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/error/failures.dart';
import '../../domain/repositories/image_upload_repository.dart';

class ImageUploadRepositoryImpl implements ImageUploadRepository {
  @override
  Future<Either<Failure, String>> uploadImage({
    required String filePath,
    required String fileName,
    required String userId,
    Function(double)? onProgress,
  }) async {
    try {
      final file = XFile(filePath);
      
      final bucketName = 'meal-images';
      final path = '$userId/$fileName';
      
      await Supabase.instance.client.storage.from(bucketName).upload(
        path,
        file,
        fileOptions: FileOptions(
          cacheControl: '3600',
          upsert: true,
        ),
      );
      
      final publicUrl = Supabase.instance.client.storage
          .from(bucketName)
          .getPublicUrl(path);
      
      return Right(publicUrl);
    } on StorageException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> compressImage(String filePath) async {
    try {
      final imageBytes = await XFile(filePath).readAsBytes();
      final image = img.decodeImage(imageBytes);
      
      if (image == null) {
        return const Left(ValidationFailure('Failed to decode image'));
      }
      
      // Resize if image is too large (max 1920x1920)
      final maxSize = 1920;
      if (image.width > maxSize || image.height > maxSize) {
        final resized = img.copyResize(
          image,
          width: image.width > image.height ? maxSize : null,
          height: image.height > image.width ? maxSize : null,
          maintainAspect: true,
        );
        
        // Compress to JPEG with 85% quality
        final compressed = img.encodeJpg(resized, quality: 85);
        
        // Save compressed image to temp file
        final tempPath = filePath.replaceAll('.jpg', '_compressed.jpg')
            .replaceAll('.jpeg', '_compressed.jpg')
            .replaceAll('.png', '_compressed.jpg');
        
        await File(tempPath).writeAsBytes(compressed);
        
        return Right(tempPath);
      }
      
      // Just compress if size is acceptable
      final compressed = img.encodeJpg(image, quality: 85);
      final tempPath = filePath.replaceAll('.jpg', '_compressed.jpg')
          .replaceAll('.jpeg', '_compressed.jpg')
          .replaceAll('.png', '_compressed.jpg');
      
      await File(tempPath).writeAsBytes(compressed);
      
      return Right(tempPath);
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteImage(String publicUrl) async {
    try {
      // Extract path from public URL
      final uri = Uri.parse(publicUrl);
      final path = uri.pathSegments.last;
      
      final bucketName = 'meal-images';
      
      await Supabase.instance.client.storage.from(bucketName).remove([path]);
      
      return const Right(null);
    } on StorageException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
}
