import 'package:equatable/equatable.dart';

class TransactionEntity extends Equatable {
  const TransactionEntity({
    required this.id,
    this.walletId,
    this.fromWalletId,
    this.toWalletId,
    this.allocationId,
    this.toAllocationId,
    this.budgetScope,
    this.incomeSourceId,
    this.categoryId,
    this.transferType,
    required this.amount,
    required this.type,
    required this.createdAt,
    this.notes,
  });

  final String id;
  final String? walletId;
  final String? fromWalletId;
  final String? toWalletId;
  final String? allocationId;
  final String? toAllocationId;
  final String? budgetScope;
  final String? incomeSourceId;
  final String? categoryId;
  final String? transferType;
  final double amount;
  final String type;
  final DateTime createdAt;
  final String? notes;

  TransactionEntity copyWith({
    String? id,
    String? walletId,
    String? fromWalletId,
    String? toWalletId,
    String? allocationId,
    String? toAllocationId,
    String? budgetScope,
    String? incomeSourceId,
    String? categoryId,
    String? transferType,
    double? amount,
    String? type,
    DateTime? createdAt,
    String? notes,
  }) {
    return TransactionEntity(
      id: id ?? this.id,
      walletId: walletId ?? this.walletId,
      fromWalletId: fromWalletId ?? this.fromWalletId,
      toWalletId: toWalletId ?? this.toWalletId,
      allocationId: allocationId ?? this.allocationId,
      toAllocationId: toAllocationId ?? this.toAllocationId,
      budgetScope: budgetScope ?? this.budgetScope,
      incomeSourceId: incomeSourceId ?? this.incomeSourceId,
      categoryId: categoryId ?? this.categoryId,
      transferType: transferType ?? this.transferType,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      createdAt: createdAt ?? this.createdAt,
      notes: notes ?? this.notes,
    );
  }

  @override
  List<Object?> get props => [
        id,
        walletId,
        fromWalletId,
        toWalletId,
        allocationId,
        toAllocationId,
        budgetScope,
        incomeSourceId,
        categoryId,
        transferType,
        amount,
        type,
        createdAt,
        notes,
      ];
}
