import 'dart:typed_data';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/post_entity.dart';

abstract class SocialRepository {
  Future<Either<Failure, PostEntity>> createPost(String description, String? postImageUrl, String? postUserProfileImageUrl);
  Future<Either<Failure, String>> uploadPostImage(Uint8List file);
  Future<Either<Failure, List<PostEntity>>> getFeed();
  Future<Either<Failure, PostEntity>> toggleLike(String postId);
}
