import '../../domain/entities/post_entity.dart';

class PostModel extends PostEntity {
  const PostModel({
    required super.id,
    required super.description,
    required super.userId,
    required super.name,
    required super.likes,
    required super.datePublished,
    required super.postImageUrl,
    required super.postUserProfileImageUrl,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['_id'] ?? json['id'],
      description: json['description'],
      userId: json['user'],
      name: json['name'],
      likes: List<String>.from(json['likes'] ?? []),
      datePublished: DateTime.parse(json['createdAt']),
      postImageUrl: json['postImageUrl'] ?? '',
      postUserProfileImageUrl: json['postUserProfileImageUrl'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'description': description,
      'user': userId,
      'name': name,
      'likes': likes,
      'createdAt': datePublished.toIso8601String(),
      'postImageUrl': postImageUrl,
      'postUserProfileImageUrl': postUserProfileImageUrl,
    };
  }
}
