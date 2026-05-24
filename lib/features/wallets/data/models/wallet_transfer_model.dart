import 'package:mezanya/features/wallets/domain/entities/wallet_transfer_entity.dart';

class WalletTransferModel extends WalletTransferEntity {
  const WalletTransferModel({
    required super.id,
    required super.fromWalletId,
    required super.toWalletId,
    required super.amount,
    required super.createdAt,
    super.notes,
  });

  factory WalletTransferModel.fromJson(Map<String, dynamic> json) {
    return WalletTransferModel(
      id: json['id'] as String,
      fromWalletId: json['fromWalletId'] as String,
      toWalletId: json['toWalletId'] as String,
      amount: (json['amount'] as num).toDouble(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      notes: json['notes'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'fromWalletId': fromWalletId,
        'toWalletId': toWalletId,
        'amount': amount,
        'createdAt': createdAt.toIso8601String(),
        'notes': notes,
      };

  factory WalletTransferModel.fromEntity(WalletTransferEntity entity) {
    return WalletTransferModel(
      id: entity.id,
      fromWalletId: entity.fromWalletId,
      toWalletId: entity.toWalletId,
      amount: entity.amount,
      createdAt: entity.createdAt,
      notes: entity.notes,
    );
  }

  WalletTransferEntity toEntity() => WalletTransferEntity(
        id: id,
        fromWalletId: fromWalletId,
        toWalletId: toWalletId,
        amount: amount,
        createdAt: createdAt,
        notes: notes,
      );
}
