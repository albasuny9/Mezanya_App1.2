import 'package:mezanya/features/goals/domain/entities/goal_entity.dart';

class GoalModel extends GoalEntity {
  const GoalModel({
    required super.id,
    required super.name,
    required super.targetAmount,
    required super.startDate,
    required super.endDate,
    required super.icon,
    required super.iconColor,
    super.notes,
  });

  factory GoalModel.fromJson(Map<String, dynamic> json) {
    return GoalModel(
      id: json['id'] as String,
      name: json['name'] as String,
      targetAmount: (json['targetAmount'] as num).toDouble(),
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      icon: json['icon'] as String,
      iconColor: json['iconColor'] as String,
      notes: json['notes'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'targetAmount': targetAmount,
        'startDate': startDate.toIso8601String(),
        'endDate': endDate.toIso8601String(),
        'icon': icon,
        'iconColor': iconColor,
        'notes': notes,
      };

  factory GoalModel.fromEntity(GoalEntity entity) {
    return GoalModel(
      id: entity.id,
      name: entity.name,
      targetAmount: entity.targetAmount,
      startDate: entity.startDate,
      endDate: entity.endDate,
      icon: entity.icon,
      iconColor: entity.iconColor,
      notes: entity.notes,
    );
  }

  GoalEntity toEntity() => GoalEntity(
        id: id,
        name: name,
        targetAmount: targetAmount,
        startDate: startDate,
        endDate: endDate,
        icon: icon,
        iconColor: iconColor,
        notes: notes,
      );
}
