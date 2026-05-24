import 'package:equatable/equatable.dart';

class WalletEntity extends Equatable {
  const WalletEntity({
    required this.id,
    required this.name,
    required this.balance,
    required this.reservedForSavings,
    this.icon,
    this.iconColor,
    required this.isHighlighted,
  });

  final String id;
  final String name;
  final double balance;
  final double reservedForSavings;
  final String? icon;
  final String? iconColor;
  final bool isHighlighted;

  WalletEntity copyWith({
    String? id,
    String? name,
    double? balance,
    double? reservedForSavings,
    String? icon,
    String? iconColor,
    bool? isHighlighted,
  }) {
    return WalletEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      balance: balance ?? this.balance,
      reservedForSavings: reservedForSavings ?? this.reservedForSavings,
      icon: icon ?? this.icon,
      iconColor: iconColor ?? this.iconColor,
      isHighlighted: isHighlighted ?? this.isHighlighted,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        balance,
        reservedForSavings,
        icon,
        iconColor,
        isHighlighted,
      ];
}
