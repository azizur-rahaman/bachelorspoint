import '../../domain/entities/mess_entity.dart';

class MessModel extends MessEntity {
  const MessModel({
    required super.id,
    required super.name,
    required super.messId,
    required super.totalDeposit,
    required super.totalMeal,
    required super.totalBazar,
    required super.managers,
    required super.members,
  });

  factory MessModel.fromJson(Map<String, dynamic> json) {
    return MessModel(
      id: json['_id'] ?? json['id'],
      name: json['name'],
      messId: json['messId'],
      totalDeposit: (json['totalDeposit'] as num).toDouble(),
      totalMeal: (json['totalMeal'] as num).toDouble(),
      totalBazar: (json['totalBazar'] as num).toDouble(),
      managers: List<String>.from(json['managers'] ?? []),
      members: List<String>.from(json['members'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'messId': messId,
      'totalDeposit': totalDeposit,
      'totalMeal': totalMeal,
      'totalBazar': totalBazar,
      'managers': managers,
      'members': members,
    };
  }
}
