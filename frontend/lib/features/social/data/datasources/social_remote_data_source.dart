import 'dart:typed_data';
import 'package:dio/dio.dart';
import '../../../../core/api/api_client.dart';
import '../models/post_model.dart';

abstract class SocialRemoteDataSource {
  Future<PostModel> createPost(String description, String? postImageUrl, String? postUserProfileImageUrl);
  Future<String> uploadPostImage(Uint8List file);
  Future<List<PostModel>> getFeed();
  Future<PostModel> toggleLike(String postId);
}

class SocialRemoteDataSourceImpl implements SocialRemoteDataSource {
  final ApiClient _apiClient;

  SocialRemoteDataSourceImpl(this._apiClient);

  @override
  Future<PostModel> createPost(String description, String? postImageUrl, String? postUserProfileImageUrl) async {
    final response = await _apiClient.post('/social/post', data: {
      'description': description,
      'postImageUrl': postImageUrl,
      'postUserProfileImageUrl': postUserProfileImageUrl,
    });
    return PostModel.fromJson(response.data);
  }

  @override
  Future<String> uploadPostImage(Uint8List file) async {
    final formData = FormData.fromMap({
      'file': MultipartFile.fromBytes(file, filename: 'upload.jpg'),
    });

    final response = await _apiClient.post('/social/upload', data: formData);
    return response.data['url'];
  }

  @override
  Future<List<PostModel>> getFeed() async {
    final response = await _apiClient.get('/social/feed');
    return (response.data as List).map((json) => PostModel.fromJson(json)).toList();
  }

  @override
  Future<PostModel> toggleLike(String postId) async {
    final response = await _apiClient.post('/social/like/$postId');
    return PostModel.fromJson(response.data);
  }
}
