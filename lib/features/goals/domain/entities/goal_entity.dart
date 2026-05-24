import 'package:equatable/equatable.dart';

class GoalEntity extends Equatable {
  const GoalEntity({
    required this.id,
    required this.name,
    required this.targetAmount,
    required this.startDate,
    required this.endDate,
    required this.icon,
    required this.iconColor,
    this.notes,
  });

  final String id;
  final String name;
  final double targetAmount;
  final DateTime startDate;
  final DateTime endDate;
  final String icon;
  final String iconColor;
  final String? notes;

  GoalEntity copyWith({
    String? id,
    String? name,
    double? targetAmount,
    DateTime? startDate,
    DateTime? endDate,
    String? icon,
    String? iconColor,
    String? notes,
  }) {
    return GoalEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      targetAmount: targetAmount ?? this.targetAmount,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      icon: icon ?? this.icon,
      iconColor: iconColor ?? this.iconColor,
      notes: notes ?? this.notes,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        targetAmount,
        startDate,
        endDate,
        icon,
        iconColor,
        notes,
      ];
}
