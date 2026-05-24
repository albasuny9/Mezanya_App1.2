import 'package:equatable/equatable.dart';

class IncomeSourceEntity extends Equatable {
  const IncomeSourceEntity({
    required this.id,
    required this.name,
    required this.amount,
    required this.date,
    required this.type,
    required this.targetWalletId,
    required this.isVariable,
    required this.isDefault,
    this.snoozedUntil,
  });

  final String id;
  final String name;
  final double amount;
  final int date;
  final String type;
  final String targetWalletId;
  final bool isVariable;
  final bool isDefault;
  final String? snoozedUntil;

  IncomeSourceEntity copyWith({
    String? id,
    String? name,
    double? amount,
    int? date,
    String? type,
    String? targetWalletId,
    bool? isVariable,
    bool? isDefault,
    String? snoozedUntil,
  }) {
    return IncomeSourceEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      type: type ?? this.type,
      targetWalletId: targetWalletId ?? this.targetWalletId,
      isVariable: isVariable ?? this.isVariable,
      isDefault: isDefault ?? this.isDefault,
      snoozedUntil: snoozedUntil ?? this.snoozedUntil,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        amount,
        date,
        type,
        targetWalletId,
        isVariable,
        isDefault,
        snoozedUntil,
      ];
}
