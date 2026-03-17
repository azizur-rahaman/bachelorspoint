import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/post_entity.dart';
import '../repositories/social_repository.dart';

class CreatePostUseCase {
  final SocialRepository _repository;

  CreatePostUseCase(this._repository);

  Future<Either<Failure, PostEntity>> call(String description, String? postImageUrl, String? postUserProfileImageUrl) async {
    return await _repository.createPost(description, postImageUrl, postUserProfileImageUrl);
  }
}
