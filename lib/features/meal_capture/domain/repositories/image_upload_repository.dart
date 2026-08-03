import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';

abstract class ImageUploadRepository {
  Future<Either<Failure, String>> uploadImage({
    required String filePath,
    required String fileName,
    required String userId,
    Function(double)? onProgress,
  });
  
  Future<Either<Failure, String>> compressImage(String filePath);
  
  Future<Either<Failure, void>> deleteImage(String publicUrl);
}
