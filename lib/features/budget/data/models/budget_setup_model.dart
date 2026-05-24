import 'package:mezanya/features/budget/data/models/allocation_model.dart';
import 'package:mezanya/features/budget/data/models/debt_model.dart';
import 'package:mezanya/features/budget/data/models/income_source_model.dart';
import 'package:mezanya/features/budget/data/models/linked_wallet_model.dart';
import 'package:mezanya/features/budget/domain/entities/budget_setup_entity.dart';

class BudgetSetupModel extends BudgetSetupEntity {
  const BudgetSetupModel({
    required super.startDay,
    required super.cycleMode,
    required super.bufferEndBehavior,
    required super.incomeSources,
    required super.allocations,
    required super.linkedWallets,
    required super.debts,
    required super.totalIncome,
    required super.totalAllocated,
    required super.unallocatedAmount,
  });

  factory BudgetSetupModel.fromJson(Map<String, dynamic> json) {
    return BudgetSetupModel(
      startDay: json['startDay'] as int? ?? 1,
      cycleMode: json['cycleMode'] as String? ?? 'monthly',
      bufferEndBehavior: json['bufferEndBehavior'] as String? ?? 'carry',
      incomeSources: (json['incomeSources'] as List<dynamic>? ?? [])
          .map(
            (item) =>
                IncomeSourceModel.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
      allocations: (json['allocations'] as List<dynamic>? ?? [])
          .map(
            (item) =>
                AllocationModel.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
      linkedWallets: (json['linkedWallets'] as List<dynamic>? ?? [])
          .map(
            (item) =>
                LinkedWalletModel.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
      debts: (json['debts'] as List<dynamic>? ?? [])
          .map((item) => DebtModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      totalIncome: (json['totalIncome'] as num?)?.toDouble() ?? 0,
      totalAllocated: (json['totalAllocated'] as num?)?.toDouble() ?? 0,
      unallocatedAmount: (json['unallocatedAmount'] as num?)?.toDouble() ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'startDay': startDay,
        'cycleMode': cycleMode,
        'bufferEndBehavior': bufferEndBehavior,
        'incomeSources': incomeSources
            .map((s) => IncomeSourceModel.fromEntity(s).toJson())
            .toList(),
        'allocations': allocations
            .map((a) => AllocationModel.fromEntity(a).toJson())
            .toList(),
        'linkedWallets': linkedWallets
            .map((j) => LinkedWalletModel.fromEntity(j).toJson())
            .toList(),
        'debts': debts.map((d) => DebtModel.fromEntity(d).toJson()).toList(),
        'totalIncome': totalIncome,
        'totalAllocated': totalAllocated,
        'unallocatedAmount': unallocatedAmount,
      };

  factory BudgetSetupModel.fromEntity(BudgetSetupEntity entity) {
    return BudgetSetupModel(
      startDay: entity.startDay,
      cycleMode: entity.cycleMode,
      bufferEndBehavior: entity.bufferEndBehavior,
      incomeSources: entity.incomeSources,
      allocations: entity.allocations,
      linkedWallets: entity.linkedWallets,
      debts: entity.debts,
      totalIncome: entity.totalIncome,
      totalAllocated: entity.totalAllocated,
      unallocatedAmount: entity.unallocatedAmount,
    );
  }

  BudgetSetupEntity toEntity() => BudgetSetupEntity(
        startDay: startDay,
        cycleMode: cycleMode,
        bufferEndBehavior: bufferEndBehavior,
        incomeSources: incomeSources,
        allocations: allocations,
        linkedWallets: linkedWallets,
        debts: debts,
        totalIncome: totalIncome,
        totalAllocated: totalAllocated,
        unallocatedAmount: unallocatedAmount,
      );

  static BudgetSetupModel empty() => const BudgetSetupModel(
        startDay: 1,
        cycleMode: 'monthly',
        bufferEndBehavior: 'carry',
        incomeSources: [],
        allocations: [],
        linkedWallets: [],
        debts: [],
        totalIncome: 0,
        totalAllocated: 0,
        unallocatedAmount: 0,
      );
}
