import 'package:mezanya/features/budget/domain/entities/linked_wallet_entity.dart';
import 'package:mezanya/features/categories/data/models/category_model.dart';

class JarWalletSourceModel extends JarWalletSource {
  const JarWalletSourceModel({
    required super.walletId,
    required super.amount,
  });

  factory JarWalletSourceModel.fromJson(Map<String, dynamic> json) {
    return JarWalletSourceModel(
      walletId: json['walletId'] as String,
      amount: (json['amount'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        'walletId': walletId,
        'amount': amount,
      };

  factory JarWalletSourceModel.fromEntity(JarWalletSource entity) {
    return JarWalletSourceModel(
      walletId: entity.walletId,
      amount: entity.amount,
    );
  }

  JarWalletSource toEntity() => JarWalletSource(
        walletId: walletId,
        amount: amount,
      );
}

class LinkedWalletEntityFundingModel extends LinkedWalletEntityFunding {
  const LinkedWalletEntityFundingModel({
    required super.id,
    required super.incomeSourceId,
    required super.plannedAmount,
    required super.isPhysical,
  });

  factory LinkedWalletEntityFundingModel.fromJson(Map<String, dynamic> json) {
    return LinkedWalletEntityFundingModel(
      id: json['id'] as String,
      incomeSourceId: json['incomeSourceId'] as String,
      plannedAmount: (json['plannedAmount'] as num).toDouble(),
      isPhysical: json['isPhysical'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'incomeSourceId': incomeSourceId,
        'plannedAmount': plannedAmount,
        'isPhysical': isPhysical,
      };

  factory LinkedWalletEntityFundingModel.fromEntity(
    LinkedWalletEntityFunding entity,
  ) {
    return LinkedWalletEntityFundingModel(
      id: entity.id,
      incomeSourceId: entity.incomeSourceId,
      plannedAmount: entity.plannedAmount,
      isPhysical: entity.isPhysical,
    );
  }

  LinkedWalletEntityFunding toEntity() => LinkedWalletEntityFunding(
        id: id,
        incomeSourceId: incomeSourceId,
        plannedAmount: plannedAmount,
        isPhysical: isPhysical,
      );
}

class LinkedWalletModel extends LinkedWalletEntity {
  const LinkedWalletModel({
    required super.id,
    required super.name,
    required super.balance,
    required super.monthlyAmount,
    required super.executionDay,
    required super.fundingSource,
    required super.funding,
    required super.icon,
    required super.iconColor,
    required super.automationType,
    required super.categories,
    required super.walletBalances,
    required super.walletSources,
    required super.isHighlighted,
    required super.pendingDistribution,
    required super.pendingDistributionWalletId,
    required super.pendingDistributionSourceId,
  });

  factory LinkedWalletModel.fromJson(Map<String, dynamic> json) {
    return LinkedWalletModel(
      id: json['id'] as String,
      name: json['name'] as String,
      balance: (json['balance'] as num).toDouble(),
      monthlyAmount: (json['monthlyAmount'] as num).toDouble(),
      executionDay: json['executionDay'] as int,
      fundingSource: json['fundingSource'] as String,
      funding: (json['funding'] as List<dynamic>? ?? [])
          .map(
            (item) => LinkedWalletEntityFundingModel.fromJson(
              item as Map<String, dynamic>,
            ),
          )
          .toList(),
      icon: json['icon'] as String,
      iconColor: json['iconColor'] as String,
      automationType: json['automationType'] as String,
      categories: (json['categories'] as List<dynamic>? ?? [])
          .map(
            (item) => CategoryModel.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
      walletBalances: (json['walletBalances'] as Map<String, dynamic>? ?? {})
          .map((key, value) => MapEntry(key, (value as num).toDouble())),
      walletSources: (json['walletSources'] as List<dynamic>? ?? [])
          .map(
            (item) =>
                JarWalletSourceModel.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
      isHighlighted: json['isHighlighted'] as bool? ?? false,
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
        'monthlyAmount': monthlyAmount,
        'executionDay': executionDay,
        'fundingSource': fundingSource,
        'funding': funding
            .map((f) => LinkedWalletEntityFundingModel.fromEntity(f).toJson())
            .toList(),
        'icon': icon,
        'iconColor': iconColor,
        'automationType': automationType,
        'categories': categories
            .map((c) => CategoryModel.fromEntity(c).toJson())
            .toList(),
        'walletBalances': walletBalances,
        'walletSources': walletSources
            .map((s) => JarWalletSourceModel.fromEntity(s).toJson())
            .toList(),
        'isHighlighted': isHighlighted,
        'pendingDistribution': pendingDistribution,
        'pendingDistributionWalletId': pendingDistributionWalletId,
        'pendingDistributionSourceId': pendingDistributionSourceId,
      };

  factory LinkedWalletModel.fromEntity(LinkedWalletEntity entity) {
    return LinkedWalletModel(
      id: entity.id,
      name: entity.name,
      balance: entity.balance,
      monthlyAmount: entity.monthlyAmount,
      executionDay: entity.executionDay,
      fundingSource: entity.fundingSource,
      funding: entity.funding,
      icon: entity.icon,
      iconColor: entity.iconColor,
      automationType: entity.automationType,
      categories: entity.categories,
      walletBalances: entity.walletBalances,
      walletSources: entity.walletSources,
      isHighlighted: entity.isHighlighted,
      pendingDistribution: entity.pendingDistribution,
      pendingDistributionWalletId: entity.pendingDistributionWalletId,
      pendingDistributionSourceId: entity.pendingDistributionSourceId,
    );
  }

  LinkedWalletEntity toEntity() => LinkedWalletEntity(
        id: id,
        name: name,
        balance: balance,
        monthlyAmount: monthlyAmount,
        executionDay: executionDay,
        fundingSource: fundingSource,
        funding: funding,
        icon: icon,
        iconColor: iconColor,
        automationType: automationType,
        categories: categories,
        walletBalances: walletBalances,
        walletSources: walletSources,
        isHighlighted: isHighlighted,
        pendingDistribution: pendingDistribution,
        pendingDistributionWalletId: pendingDistributionWalletId,
        pendingDistributionSourceId: pendingDistributionSourceId,
      );
}
