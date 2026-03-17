import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/post_entity.dart';
import '../repositories/social_repository.dart';

class GetFeedUseCase {
  final SocialRepository _repository;

  GetFeedUseCase(this._repository);

  Future<Either<Failure, List<PostEntity>>> call() async {
    return await _repository.getFeed();
  }
}
