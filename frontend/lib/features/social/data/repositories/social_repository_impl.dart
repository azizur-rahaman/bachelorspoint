import 'dart:typed_data';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/post_entity.dart';
import '../../domain/repositories/social_repository.dart';
import '../datasources/social_remote_data_source.dart';

class SocialRepositoryImpl implements SocialRepository {
  final SocialRemoteDataSource remoteDataSource;

  SocialRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, PostEntity>> createPost(
      String description, String? postImageUrl, String? postUserProfileImageUrl) async {
    try {
      final post = await remoteDataSource.createPost(description, postImageUrl, postUserProfileImageUrl);
      return Right(post);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> uploadPostImage(Uint8List file) async {
    try {
      final url = await remoteDataSource.uploadPostImage(file);
      return Right(url);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<PostEntity>>> getFeed() async {
    try {
      final posts = await remoteDataSource.getFeed();
      return Right(posts);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, PostEntity>> toggleLike(String postId) async {
    try {
      final post = await remoteDataSource.toggleLike(postId);
      return Right(post);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
