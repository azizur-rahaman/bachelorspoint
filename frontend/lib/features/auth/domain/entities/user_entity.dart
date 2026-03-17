class UserEntity {
  final String id;
  final String name;
  final String email;
  final String? messId;
  final String? photoUrl;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    this.messId,
    this.photoUrl,
  });
}
