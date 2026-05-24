import 'package:equatable/equatable.dart';

class DebtEntity extends Equatable {
  const DebtEntity({
    required this.id,
    required this.name,
    required this.amount,
    required this.executionDay,
    required this.type,
    required this.fundingSource,
    this.recurringTransactionId,
    required this.kind,
    this.principalTotal,
    this.installmentCount,
    this.downPayment,
    required this.recurrencePattern,
    this.monthOfYear,
  });

  final String id;
  final String name;
  final double amount;
  final int executionDay;
  final String type;
  final String fundingSource;
  final String? recurringTransactionId;
  final String kind;
  final double? principalTotal;
  final int? installmentCount;
  final double? downPayment;
  final String recurrencePattern;
  final int? monthOfYear;

  DebtEntity copyWith({
    String? id,
    String? name,
    double? amount,
    int? executionDay,
    String? type,
    String? fundingSource,
    String? recurringTransactionId,
    String? kind,
    double? principalTotal,
    int? installmentCount,
    double? downPayment,
    String? recurrencePattern,
    int? monthOfYear,
  }) {
    return DebtEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      amount: amount ?? this.amount,
      executionDay: executionDay ?? this.executionDay,
      type: type ?? this.type,
      fundingSource: fundingSource ?? this.fundingSource,
      recurringTransactionId:
          recurringTransactionId ?? this.recurringTransactionId,
      kind: kind ?? this.kind,
      principalTotal: principalTotal ?? this.principalTotal,
      installmentCount: installmentCount ?? this.installmentCount,
      downPayment: downPayment ?? this.downPayment,
      recurrencePattern: recurrencePattern ?? this.recurrencePattern,
      monthOfYear: monthOfYear ?? this.monthOfYear,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        amount,
        executionDay,
        type,
        fundingSource,
        recurringTransactionId,
        kind,
        principalTotal,
        installmentCount,
        downPayment,
        recurrencePattern,
        monthOfYear,
      ];
}
