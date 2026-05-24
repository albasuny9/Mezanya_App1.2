import 'package:equatable/equatable.dart';
import 'package:mezanya/features/categories/domain/entities/category_entity.dart';

class AllocationFundingEntity extends Equatable {
  const AllocationFundingEntity({
    required this.id,
    required this.incomeSourceId,
    required this.plannedAmount,
  });

  final String id;
  final String incomeSourceId;
  final double plannedAmount;

  AllocationFundingEntity copyWith({
    String? id,
    String? incomeSourceId,
    double? plannedAmount,
  }) {
    return AllocationFundingEntity(
      id: id ?? this.id,
      incomeSourceId: incomeSourceId ?? this.incomeSourceId,
      plannedAmount: plannedAmount ?? this.plannedAmount,
    );
  }

  @override
  List<Object?> get props => [id, incomeSourceId, plannedAmount];
}

class AllocationEntity extends Equatable {
  const AllocationEntity({
    required this.id,
    required this.name,
    required this.balance,
    required this.icon,
    required this.iconColor,
    required this.rolloverBehavior,
    required this.funding,
    required this.categories,
    required this.walletBalances,
    required this.automationType,
    required this.pendingDistribution,
    required this.pendingDistributionWalletId,
    required this.pendingDistributionSourceId,
  });

  final String id;
  final String name;
  final double balance;
  final String icon;
  final String iconColor;
  final String rolloverBehavior;
  final List<AllocationFundingEntity> funding;
  final List<CategoryEntity> categories;
  final Map<String, double> walletBalances;
  final String automationType;
  final double pendingDistribution;
  final String pendingDistributionWalletId;
  final String pendingDistributionSourceId;

  AllocationEntity copyWith({
    String? id,
    String? name,
    double? balance,
    String? icon,
    String? iconColor,
    String? rolloverBehavior,
    List<AllocationFundingEntity>? funding,
    List<CategoryEntity>? categories,
    Map<String, double>? walletBalances,
    String? automationType,
    double? pendingDistribution,
    String? pendingDistributionWalletId,
    String? pendingDistributionSourceId,
  }) {
    return AllocationEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      balance: balance ?? this.balance,
      icon: icon ?? this.icon,
      iconColor: iconColor ?? this.iconColor,
      rolloverBehavior: rolloverBehavior ?? this.rolloverBehavior,
      funding: funding ?? this.funding,
      categories: categories ?? this.categories,
      walletBalances: walletBalances ?? this.walletBalances,
      automationType: automationType ?? this.automationType,
      pendingDistribution:
          pendingDistribution ?? this.pendingDistribution,
      pendingDistributionWalletId:
          pendingDistributionWalletId ?? this.pendingDistributionWalletId,
      pendingDistributionSourceId:
          pendingDistributionSourceId ?? this.pendingDistributionSourceId,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        balance,
        icon,
        iconColor,
        rolloverBehavior,
        funding,
        categories,
        walletBalances,
        automationType,
        pendingDistribution,
        pendingDistributionWalletId,
        pendingDistributionSourceId,
      ];
}
