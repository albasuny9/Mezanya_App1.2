import 'package:mezanya/features/budget/domain/entities/allocation_entity.dart';
import 'package:mezanya/features/categories/data/models/category_model.dart';

class AllocationFundingModel extends AllocationFundingEntity {
  const AllocationFundingModel({
    required super.id,
    required super.incomeSourceId,
    required super.plannedAmount,
  });

  factory AllocationFundingModel.fromJson(Map<String, dynamic> json) {
    return AllocationFundingModel(
      id: json['id'] as String,
      incomeSourceId: json['incomeSourceId'] as String,
      plannedAmount: (json['plannedAmount'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'incomeSourceId': incomeSourceId,
        'plannedAmount': plannedAmount,
      };

  factory AllocationFundingModel.fromEntity(AllocationFundingEntity entity) {
    return AllocationFundingModel(
      id: entity.id,
      incomeSourceId: entity.incomeSourceId,
      plannedAmount: entity.plannedAmount,
    );
  }

  AllocationFundingEntity toEntity() => AllocationFundingEntity(
        id: id,
        incomeSourceId: incomeSourceId,
        plannedAmount: plannedAmount,
      );
}

class AllocationModel extends AllocationEntity {
  const AllocationModel({
    required super.id,
    required super.name,
    required super.balance,
    required super.icon,
    required super.iconColor,
    required super.rolloverBehavior,
    required super.funding,
    required super.categories,
    required super.walletBalances,
    required super.automationType,
    required super.pendingDistribution,
    required super.pendingDistributionWalletId,
    required super.pendingDistributionSourceId,
  });

  factory AllocationModel.fromJson(Map<String, dynamic> json) {
    return AllocationModel(
      id: json['id'] as String,
      name: json['name'] as String,
      balance: (json['balance'] as num).toDouble(),
      icon: json['icon'] as String,
      iconColor: json['iconColor'] as String,
      rolloverBehavior: json['rolloverBehavior'] as String,
      funding: (json['funding'] as List<dynamic>? ?? [])
          .map(
            (item) =>
                AllocationFundingModel.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
      categories: (json['categories'] as List<dynamic>? ?? [])
          .map(
            (item) => CategoryModel.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
      walletBalances: (json['walletBalances'] as Map<String, dynamic>? ?? {})
          .map((key, value) => MapEntry(key, (value as num).toDouble())),
      automationType: json['automationType'] as String,
      pendingDistribution:
          (json['pendingDistribution'] as num?)?.toDouble() ?? 0,
      pendingDistributionWalletId:
          json['pendingDistributionWalletId'] as String? ?? '',
      pendingDistributionSourceId:
          json['pendingDistributionSourceId'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'balance': balance,
        'icon': icon,
        'iconColor': iconColor,
        'rolloverBehavior': rolloverBehavior,
        'funding': funding
            .map((f) => AllocationFundingModel.fromEntity(f).toJson())
            .toList(),
        'categories': categories
            .map((c) => CategoryModel.fromEntity(c).toJson())
            .toList(),
        'walletBalances': walletBalances,
        'automationType': automationType,
        'pendingDistribution': pendingDistribution,
        'pendingDistributionWalletId': pendingDistributionWalletId,
        'pendingDistributionSourceId': pendingDistributionSourceId,
      };

  factory AllocationModel.fromEntity(AllocationEntity entity) {
    return AllocationModel(
      id: entity.id,
      name: entity.name,
      balance: entity.balance,
      icon: entity.icon,
      iconColor: entity.iconColor,
      rolloverBehavior: entity.rolloverBehavior,
      funding: entity.funding,
      categories: entity.categories,
      walletBalances: entity.walletBalances,
      automationType: entity.automationType,
      pendingDistribution: entity.pendingDistribution,
      pendingDistributionWalletId: entity.pendingDistributionWalletId,
      pendingDistributionSourceId: entity.pendingDistributionSourceId,
    );
  }

  AllocationEntity toEntity() => AllocationEntity(
        id: id,
        name: name,
        balance: balance,
        icon: icon,
        iconColor: iconColor,
        rolloverBehavior: rolloverBehavior,
        funding: funding,
        categories: categories,
        walletBalances: walletBalances,
        automationType: automationType,
        pendingDistribution: pendingDistribution,
        pendingDistributionWalletId: pendingDistributionWalletId,
        pendingDistributionSourceId: pendingDistributionSourceId,
      );
}
