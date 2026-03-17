class MessEntity {
  final String id;
  final String name;
  final String messId;
  final double totalDeposit;
  final double totalMeal;
  final double totalBazar;
  final List<String> managers;
  final List<String> members;

  const MessEntity({
    required this.id,
    required this.name,
    required this.messId,
    required this.totalDeposit,
    required this.totalMeal,
    required this.totalBazar,
    required this.managers,
    required this.members,
  });
}
