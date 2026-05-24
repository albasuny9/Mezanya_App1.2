import 'package:equatable/equatable.dart';

class WalletTransferEntity extends Equatable {
  const WalletTransferEntity({
    required this.id,
    required this.fromWalletId,
    required this.toWalletId,
    required this.amount,
    required this.createdAt,
    this.notes,
  });

  final String id;
  final String fromWalletId;
  final String toWalletId;
  final double amount;
  final DateTime createdAt;
  final String? notes;

  WalletTransferEntity copyWith({
    String? id,
    String? fromWalletId,
    String? toWalletId,
    double? amount,
    DateTime? createdAt,
    String? notes,
  }) {
    return WalletTransferEntity(
      id: id ?? this.id,
      fromWalletId: fromWalletId ?? this.fromWalletId,
      toWalletId: toWalletId ?? this.toWalletId,
      amount: amount ?? this.amount,
      createdAt: createdAt ?? this.createdAt,
      notes: notes ?? this.notes,
    );
  }

  @override
  List<Object?> get props => [
        id,
        fromWalletId,
        toWalletId,
        amount,
        createdAt,
        notes,
      ];
}
