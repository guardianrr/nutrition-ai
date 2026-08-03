import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/repositories/image_upload_repository.dart';

class UploadMealImage {
  final ImageUploadRepository repository;

  UploadMealImage(this.repository);

  Future<Either<Failure, String>> call({
    required String filePath,
    required String fileName,
    required String userId,
    Function(double)? onProgress,
  }) async {
    // First compress the image
    final compressedResult = await repository.compressImage(filePath);
    
    return compressedResult.fold(
      (failure) => Left(failure),
      (compressedPath) async {
        // Then upload the compressed image
        return await repository.uploadImage(
          filePath: compressedPath,
          fileName: fileName,
          userId: userId,
          onProgress: onProgress,
        );
      },
    );
  }
}
