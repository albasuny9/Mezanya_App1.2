import 'package:mezanya/features/budget/domain/entities/income_source_entity.dart';

class IncomeSourceModel extends IncomeSourceEntity {
  const IncomeSourceModel({
    required super.id,
    required super.name,
    required super.amount,
    required super.date,
    required super.type,
    required super.targetWalletId,
    required super.isVariable,
    required super.isDefault,
    super.snoozedUntil,
  });

  factory IncomeSourceModel.fromJson(Map<String, dynamic> json) {
    return IncomeSourceModel(
      id: json['id'] as String,
      name: json['name'] as String,
      amount: (json['amount'] as num).toDouble(),
      date: json['date'] as int,
      type: json['type'] as String,
      targetWalletId: json['targetWalletId'] as String,
      isVariable: json['isVariable'] as bool? ?? false,
      isDefault: json['isDefault'] as bool? ?? false,
      snoozedUntil: json['snoozedUntil'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'amount': amount,
        'date': date,
        'type': type,
        'targetWalletId': targetWalletId,
        'isVariable': isVariable,
        'isDefault': isDefault,
        'snoozedUntil': snoozedUntil,
      };

  factory IncomeSourceModel.fromEntity(IncomeSourceEntity entity) {
    return IncomeSourceModel(
      id: entity.id,
      name: entity.name,
      amount: entity.amount,
      date: entity.date,
      type: entity.type,
      targetWalletId: entity.targetWalletId,
      isVariable: entity.isVariable,
      isDefault: entity.isDefault,
      snoozedUntil: entity.snoozedUntil,
    );
  }

  IncomeSourceEntity toEntity() => IncomeSourceEntity(
        id: id,
        name: name,
        amount: amount,
        date: date,
        type: type,
        targetWalletId: targetWalletId,
        isVariable: isVariable,
        isDefault: isDefault,
        snoozedUntil: snoozedUntil,
      );
}
