import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:nutrition_app/core/error/failures.dart';
import 'package:nutrition_app/features/meal_capture/application/usecases/upload_meal_image.dart';
import 'package:nutrition_app/features/meal_capture/domain/repositories/image_upload_repository.dart';

class MockImageUploadRepository extends Mock implements ImageUploadRepository {}

void main() {
  late UploadMealImage useCase;
  late MockImageUploadRepository mockRepository;

  setUp(() {
    mockRepository = MockImageUploadRepository();
    useCase = UploadMealImage(mockRepository);
  });

  group('UploadMealImage', () {
    const tFilePath = '/path/to/image.jpg';
    const tFileName = 'test_image.jpg';
    const tUserId = 'user123';
    const tCompressedPath = '/path/to/image_compressed.jpg';
    const tPublicUrl = 'https://example.com/image.jpg';

    test('should compress and upload image successfully', () async {
      // Arrange
      when(() => mockRepository.compressImage(tFilePath))
          .thenAnswer((_) async => const Right(tCompressedPath));
      when(() => mockRepository.uploadImage(
            filePath: tCompressedPath,
            fileName: tFileName,
            userId: tUserId,
            onProgress: any(named: 'onProgress'),
          )).thenAnswer((_) async => const Right(tPublicUrl));

      // Act
      final result = await useCase(
        filePath: tFilePath,
        fileName: tFileName,
        userId: tUserId,
      );

      // Assert
      expect(result, const Right(tPublicUrl));
      verify(() => mockRepository.compressImage(tFilePath)).called(1);
      verify(() => mockRepository.uploadImage(
            filePath: tCompressedPath,
            fileName: tFileName,
            userId: tUserId,
            onProgress: any(named: 'onProgress'),
          )).called(1);
      verifyNoMoreInteractions(mockRepository);
    });

    test('should return failure when compression fails', () async {
      // Arrange
      final tFailure = ValidationFailure('Failed to compress image');
      when(() => mockRepository.compressImage(tFilePath))
          .thenAnswer((_) async => Left(tFailure));

      // Act
      final result = await useCase(
        filePath: tFilePath,
        fileName: tFileName,
        userId: tUserId,
      );

      // Assert
      expect(result, Left(tFailure));
      verify(() => mockRepository.compressImage(tFilePath)).called(1);
      verifyNever(() => mockRepository.uploadImage(
            filePath: any(named: 'filePath'),
            fileName: any(named: 'fileName'),
            userId: any(named: 'userId'),
            onProgress: any(named: 'onProgress'),
          ));
    });

    test('should return failure when upload fails', () async {
      // Arrange
      final tFailure = ServerFailure('Upload failed');
      when(() => mockRepository.compressImage(tFilePath))
          .thenAnswer((_) async => const Right(tCompressedPath));
      when(() => mockRepository.uploadImage(
            filePath: tCompressedPath,
            fileName: tFileName,
            userId: tUserId,
            onProgress: any(named: 'onProgress'),
          )).thenAnswer((_) async => Left(tFailure));

      // Act
      final result = await useCase(
        filePath: tFilePath,
        fileName: tFileName,
        userId: tUserId,
      );

      // Assert
      expect(result, Left(tFailure));
      verify(() => mockRepository.compressImage(tFilePath)).called(1);
      verify(() => mockRepository.uploadImage(
            filePath: tCompressedPath,
            fileName: tFileName,
            userId: tUserId,
            onProgress: any(named: 'onProgress'),
          )).called(1);
    });

    test('should call onProgress callback during upload', () async {
      // Arrange
      final progressValues = <double>[];
      when(() => mockRepository.compressImage(tFilePath))
          .thenAnswer((_) async => const Right(tCompressedPath));
      when(() => mockRepository.uploadImage(
            filePath: tCompressedPath,
            fileName: tFileName,
            userId: tUserId,
            onProgress: any(named: 'onProgress'),
          )).thenAnswer((invocation) async {
        final onProgress = invocation.namedArguments[#onProgress] as Function(double)?;
        onProgress?.call(0.5);
        return const Right(tPublicUrl);
      });

      // Act
      final result = await useCase(
        filePath: tFilePath,
        fileName: tFileName,
        userId: tUserId,
        onProgress: (progress) => progressValues.add(progress),
      );

      // Assert
      expect(result, const Right(tPublicUrl));
      expect(progressValues, contains(0.5));
    });
  });
}
