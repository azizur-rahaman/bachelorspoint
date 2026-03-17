class PostEntity {
  final String id;
  final String description;
  final String userId;
  final String name;
  final List<String> likes;
  final DateTime datePublished;
  final String postImageUrl;
  final String postUserProfileImageUrl;

  const PostEntity({
    required this.id,
    required this.description,
    required this.userId,
    required this.name,
    required this.likes,
    required this.datePublished,
    required this.postImageUrl,
    required this.postUserProfileImageUrl,
  });
}
