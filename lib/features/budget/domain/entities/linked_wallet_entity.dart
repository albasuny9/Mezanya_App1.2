import 'package:equatable/equatable.dart';
import 'package:mezanya/features/categories/domain/entities/category_entity.dart';

class JarWalletSource extends Equatable {
  const JarWalletSource({
    required this.walletId,
    required this.amount,
  });

  final String walletId;
  final double amount;

  JarWalletSource copyWith({
    String? walletId,
    double? amount,
  }) {
    return JarWalletSource(
      walletId: walletId ?? this.walletId,
      amount: amount ?? this.amount,
    );
  }

  @override
  List<Object?> get props => [walletId, amount];
}

class LinkedWalletEntityFunding extends Equatable {
  const LinkedWalletEntityFunding({
    required this.id,
    required this.incomeSourceId,
    required this.plannedAmount,
    required this.isPhysical,
  });

  final String id;
  final String incomeSourceId;
  final double plannedAmount;
  final bool isPhysical;

  LinkedWalletEntityFunding copyWith({
    String? id,
    String? incomeSourceId,
    double? plannedAmount,
    bool? isPhysical,
  }) {
    return LinkedWalletEntityFunding(
      id: id ?? this.id,
      incomeSourceId: incomeSourceId ?? this.incomeSourceId,
      plannedAmount: plannedAmount ?? this.plannedAmount,
      isPhysical: isPhysical ?? this.isPhysical,
    );
  }

  @override
  List<Object?> get props => [id, incomeSourceId, plannedAmount, isPhysical];
}

class LinkedWalletEntity extends Equatable {
  const LinkedWalletEntity({
    required this.id,
    required this.name,
    required this.balance,
    required this.monthlyAmount,
    required this.executionDay,
    required this.fundingSource,
    required this.funding,
    required this.icon,
    required this.iconColor,
    required this.automationType,
    required this.categories,
    required this.walletBalances,
    required this.walletSources,
    required this.isHighlighted,
    required this.pendingDistribution,
    required this.pendingDistributionWalletId,
    required this.pendingDistributionSourceId,
  });

  final String id;
  final String name;
  final double balance;
  final double monthlyAmount;
  final int executionDay;
  final String fundingSource;
  final List<LinkedWalletEntityFunding> funding;
  final String icon;
  final String iconColor;
  final String automationType;
  final List<CategoryEntity> categories;
  final Map<String, double> walletBalances;
  final List<JarWalletSource> walletSources;
  final bool isHighlighted;
  final double pendingDistribution;
  final String pendingDistributionWalletId;
  final String pendingDistributionSourceId;

  LinkedWalletEntity copyWith({
    String? id,
    String? name,
    double? balance,
    double? monthlyAmount,
    int? executionDay,
    String? fundingSource,
    List<LinkedWalletEntityFunding>? funding,
    String? icon,
    String? iconColor,
    String? automationType,
    List<CategoryEntity>? categories,
    Map<String, double>? walletBalances,
    List<JarWalletSource>? walletSources,
    bool? isHighlighted,
    double? pendingDistribution,
    String? pendingDistributionWalletId,
    String? pendingDistributionSourceId,
  }) {
    return LinkedWalletEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      balance: balance ?? this.balance,
      monthlyAmount: monthlyAmount ?? this.monthlyAmount,
      executionDay: executionDay ?? this.executionDay,
      fundingSource: fundingSource ?? this.fundingSource,
      funding: funding ?? this.funding,
      icon: icon ?? this.icon,
      iconColor: iconColor ?? this.iconColor,
      automationType: automationType ?? this.automationType,
      categories: categories ?? this.categories,
      walletBalances: walletBalances ?? this.walletBalances,
      walletSources: walletSources ?? this.walletSources,
      isHighlighted: isHighlighted ?? this.isHighlighted,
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
        monthlyAmount,
        executionDay,
        fundingSource,
        funding,
        icon,
        iconColor,
        automationType,
        categories,
        walletBalances,
        walletSources,
        isHighlighted,
        pendingDistribution,
        pendingDistributionWalletId,
        pendingDistributionSourceId,
      ];
}
