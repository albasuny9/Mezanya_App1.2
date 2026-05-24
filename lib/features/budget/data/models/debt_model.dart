import 'package:mezanya/features/budget/domain/entities/debt_entity.dart';

class DebtModel extends DebtEntity {
  const DebtModel({
    required super.id,
    required super.name,
    required super.amount,
    required super.executionDay,
    required super.type,
    required super.fundingSource,
    super.recurringTransactionId,
    required super.kind,
    super.principalTotal,
    super.installmentCount,
    super.downPayment,
    required super.recurrencePattern,
    super.monthOfYear,
  });

  factory DebtModel.fromJson(Map<String, dynamic> json) {
    return DebtModel(
      id: json['id'] as String,
      name: json['name'] as String,
      amount: (json['amount'] as num).toDouble(),
      executionDay: json['executionDay'] as int,
      type: json['type'] as String,
      fundingSource: json['fundingSource'] as String,
      recurringTransactionId: json['recurringTransactionId'] as String?,
      kind: json['kind'] as String,
      principalTotal: (json['principalTotal'] as num?)?.toDouble(),
      installmentCount: json['installmentCount'] as int?,
      downPayment: (json['downPayment'] as num?)?.toDouble(),
      recurrencePattern: json['recurrencePattern'] as String,
      monthOfYear: json['monthOfYear'] as int?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'amount': amount,
        'executionDay': executionDay,
        'type': type,
        'fundingSource': fundingSource,
        'recurringTransactionId': recurringTransactionId,
        'kind': kind,
        'principalTotal': principalTotal,
        'installmentCount': installmentCount,
        'downPayment': downPayment,
        'recurrencePattern': recurrencePattern,
        'monthOfYear': monthOfYear,
      };

  factory DebtModel.fromEntity(DebtEntity entity) {
    return DebtModel(
      id: entity.id,
      name: entity.name,
      amount: entity.amount,
      executionDay: entity.executionDay,
      type: entity.type,
      fundingSource: entity.fundingSource,
      recurringTransactionId: entity.recurringTransactionId,
      kind: entity.kind,
      principalTotal: entity.principalTotal,
      installmentCount: entity.installmentCount,
      downPayment: entity.downPayment,
      recurrencePattern: entity.recurrencePattern,
      monthOfYear: entity.monthOfYear,
    );
  }

  DebtEntity toEntity() => DebtEntity(
        id: id,
        name: name,
        amount: amount,
        executionDay: executionDay,
        type: type,
        fundingSource: fundingSource,
        recurringTransactionId: recurringTransactionId,
        kind: kind,
        principalTotal: principalTotal,
        installmentCount: installmentCount,
        downPayment: downPayment,
        recurrencePattern: recurrencePattern,
        monthOfYear: monthOfYear,
      );
}
