import 'package:mezanya/features/wallets/domain/entities/wallet_entity.dart';

class WalletModel extends WalletEntity {
  const WalletModel({
    required super.id,
    required super.name,
    required super.balance,
    required super.reservedForSavings,
    super.icon,
    super.iconColor,
    required super.isHighlighted,
  });

  factory WalletModel.fromJson(Map<String, dynamic> json) {
    return WalletModel(
      id: json['id'] as String,
      name: json['name'] as String,
      balance: (json['balance'] as num).toDouble(),
      reservedForSavings: (json['reservedForSavings'] as num?)?.toDouble() ?? 0,
      icon: json['icon'] as String?,
      iconColor: json['iconColor'] as String?,
      isHighlighted: json['isHighlighted'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'balance': balance,
        'reservedForSavings': reservedForSavings,
        'icon': icon,
        'iconColor': iconColor,
        'isHighlighted': isHighlighted,
      };

  factory WalletModel.fromEntity(WalletEntity entity) {
    return WalletModel(
      id: entity.id,
      name: entity.name,
      balance: entity.balance,
      reservedForSavings: entity.reservedForSavings,
      icon: entity.icon,
      iconColor: entity.iconColor,
      isHighlighted: entity.isHighlighted,
    );
  }

  WalletEntity toEntity() => WalletEntity(
        id: id,
        name: name,
        balance: balance,
        reservedForSavings: reservedForSavings,
        icon: icon,
        iconColor: iconColor,
        isHighlighted: isHighlighted,
      );
}
