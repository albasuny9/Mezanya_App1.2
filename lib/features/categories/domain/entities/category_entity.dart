import 'package:equatable/equatable.dart';

class CategoryEntity extends Equatable {
  const CategoryEntity({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.scope,
    this.allocationId,
    this.walletId,
    this.incomeSourceId,
  });

  final String id;
  final String name;
  final String icon;
  final String color;
  final String scope;
  final String? allocationId;
  final String? walletId;
  final String? incomeSourceId;

  CategoryEntity copyWith({
    String? id,
    String? name,
    String? icon,
    String? color,
    String? scope,
    String? allocationId,
    String? walletId,
    String? incomeSourceId,
  }) {
    return CategoryEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      scope: scope ?? this.scope,
      allocationId: allocationId ?? this.allocationId,
      walletId: walletId ?? this.walletId,
      incomeSourceId: incomeSourceId ?? this.incomeSourceId,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        icon,
        color,
        scope,
        allocationId,
        walletId,
        incomeSourceId,
      ];
}
