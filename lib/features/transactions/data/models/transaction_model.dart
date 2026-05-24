import 'package:mezanya/features/transactions/domain/entities/transaction_entity.dart';

class TransactionModel extends TransactionEntity {
  const TransactionModel({
    required super.id,
    super.walletId,
    super.fromWalletId,
    super.toWalletId,
    super.allocationId,
    super.toAllocationId,
    super.budgetScope,
    super.incomeSourceId,
    super.categoryId,
    super.transferType,
    required super.amount,
    required super.type,
    required super.createdAt,
    super.notes,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'] as String,
      walletId: json['walletId'] as String?,
      fromWalletId: json['fromWalletId'] as String?,
      toWalletId: json['toWalletId'] as String?,
      allocationId: json['allocationId'] as String?,
      toAllocationId: json['toAllocationId'] as String?,
      budgetScope: json['budgetScope'] as String?,
      incomeSourceId: json['incomeSourceId'] as String?,
      categoryId: json['categoryId'] as String?,
      transferType: json['transferType'] as String?,
      amount: (json['amount'] as num).toDouble(),
      type: json['type'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      notes: json['notes'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'walletId': walletId,
        'fromWalletId': fromWalletId,
        'toWalletId': toWalletId,
        'allocationId': allocationId,
        'toAllocationId': toAllocationId,
        'budgetScope': budgetScope,
        'incomeSourceId': incomeSourceId,
        'categoryId': categoryId,
        'transferType': transferType,
        'amount': amount,
        'type': type,
        'createdAt': createdAt.toIso8601String(),
        'notes': notes,
      };

  factory TransactionModel.fromEntity(TransactionEntity entity) {
    return TransactionModel(
      id: entity.id,
      walletId: entity.walletId,
      fromWalletId: entity.fromWalletId,
      toWalletId: entity.toWalletId,
      allocationId: entity.allocationId,
      toAllocationId: entity.toAllocationId,
      budgetScope: entity.budgetScope,
      incomeSourceId: entity.incomeSourceId,
      categoryId: entity.categoryId,
      transferType: entity.transferType,
      amount: entity.amount,
      type: entity.type,
      createdAt: entity.createdAt,
      notes: entity.notes,
    );
  }

  TransactionEntity toEntity() => TransactionEntity(
        id: id,
        walletId: walletId,
        fromWalletId: fromWalletId,
        toWalletId: toWalletId,
        allocationId: allocationId,
        toAllocationId: toAllocationId,
        budgetScope: budgetScope,
        incomeSourceId: incomeSourceId,
        categoryId: categoryId,
        transferType: transferType,
        amount: amount,
        type: type,
        createdAt: createdAt,
        notes: notes,
      );
}
