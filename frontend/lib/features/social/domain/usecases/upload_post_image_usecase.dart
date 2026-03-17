import 'dart:typed_data';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../repositories/social_repository.dart';

class UploadPostImageUseCase {
  final SocialRepository repository;

  UploadPostImageUseCase(this.repository);

  Future<Either<Failure, String>> call(Uint8List file) async {
    return await repository.uploadPostImage(file);
  }
}
