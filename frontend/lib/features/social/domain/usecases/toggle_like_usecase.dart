import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/post_entity.dart';
import '../repositories/social_repository.dart';

class ToggleLikeUseCase {
  final SocialRepository _repository;

  ToggleLikeUseCase(this._repository);

  Future<Either<Failure, PostEntity>> call(String postId) async {
    return await _repository.toggleLike(postId);
  }
}
