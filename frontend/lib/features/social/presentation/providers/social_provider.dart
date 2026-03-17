import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../../domain/entities/post_entity.dart';
import '../../domain/usecases/create_post_usecase.dart';
import '../../domain/usecases/get_feed_usecase.dart';
import '../../domain/usecases/toggle_like_usecase.dart';
import '../../domain/usecases/upload_post_image_usecase.dart';

class SocialProvider with ChangeNotifier {
  final CreatePostUseCase createPostUseCase;
  final GetFeedUseCase getFeedUseCase;
  final ToggleLikeUseCase toggleLikeUseCase;
  final UploadPostImageUseCase uploadPostImageUseCase;

  SocialProvider({
    required this.createPostUseCase,
    required this.getFeedUseCase,
    required this.toggleLikeUseCase,
    required this.uploadPostImageUseCase,
  });

  List<PostEntity> _posts = [];
  bool _isLoading = false;
  String? _error;

  List<PostEntity> get posts => _posts;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> getFeed() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await getFeedUseCase();
    result.fold(
      (failure) => _error = failure.message,
      (posts) => _posts = posts,
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<void> toggleLike(String postId) async {
    final result = await toggleLikeUseCase(postId);
    result.fold(
      (failure) => _error = failure.message,
      (updatedPost) {
        final index = _posts.indexWhere((p) => p.id == postId);
        if (index != -1) {
          _posts[index] = updatedPost;
          notifyListeners();
        }
      },
    );
  }

  Future<String?> uploadImage(Uint8List file) async {
    _isLoading = true;
    notifyListeners();

    final result = await uploadPostImageUseCase(file);
    String? url;
    result.fold(
      (failure) => _error = failure.message,
      (uploadedUrl) => url = uploadedUrl,
    );

    _isLoading = false;
    notifyListeners();
    return url;
  }

  Future<bool> createPost(String description, String? postImageUrl, String? postUserProfileImageUrl) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await createPostUseCase(description, postImageUrl, postUserProfileImageUrl);
    bool success = false;
    result.fold(
      (failure) => _error = failure.message,
      (post) {
        _posts.insert(0, post);
        success = true;
      },
    );

    _isLoading = false;
    notifyListeners();
    return success;
  }
}
