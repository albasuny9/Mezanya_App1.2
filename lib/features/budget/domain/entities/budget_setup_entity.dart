import 'package:equatable/equatable.dart';
import 'package:mezanya/features/budget/domain/entities/allocation_entity.dart';
import 'package:mezanya/features/budget/domain/entities/debt_entity.dart';
import 'package:mezanya/features/budget/domain/entities/income_source_entity.dart';
import 'package:mezanya/features/budget/domain/entities/linked_wallet_entity.dart';

class BudgetSetupEntity extends Equatable {
  const BudgetSetupEntity({
    required this.startDay,
    required this.cycleMode,
    required this.bufferEndBehavior,
    required this.incomeSources,
    required this.allocations,
    required this.linkedWallets,
    required this.debts,
    required this.totalIncome,
    required this.totalAllocated,
    required this.unallocatedAmount,
  });

  final int startDay;
  final String cycleMode;
  final String bufferEndBehavior;
  final List<IncomeSourceEntity> incomeSources;
  final List<AllocationEntity> allocations;
  final List<LinkedWalletEntity> linkedWallets;
  final List<DebtEntity> debts;
  final double totalIncome;
  final double totalAllocated;
  final double unallocatedAmount;

  BudgetSetupEntity copyWith({
    int? startDay,
    String? cycleMode,
    String? bufferEndBehavior,
    List<IncomeSourceEntity>? incomeSources,
    List<AllocationEntity>? allocations,
    List<LinkedWalletEntity>? linkedWallets,
    List<DebtEntity>? debts,
    double? totalIncome,
    double? totalAllocated,
    double? unallocatedAmount,
  }) {
    return BudgetSetupEntity(
      startDay: startDay ?? this.startDay,
      cycleMode: cycleMode ?? this.cycleMode,
      bufferEndBehavior: bufferEndBehavior ?? this.bufferEndBehavior,
      incomeSources: incomeSources ?? this.incomeSources,
      allocations: allocations ?? this.allocations,
      linkedWallets: linkedWallets ?? this.linkedWallets,
      debts: debts ?? this.debts,
      totalIncome: totalIncome ?? this.totalIncome,
      totalAllocated: totalAllocated ?? this.totalAllocated,
      unallocatedAmount: unallocatedAmount ?? this.unallocatedAmount,
    );
  }

  @override
  List<Object?> get props => [
        startDay,
        cycleMode,
        bufferEndBehavior,
        incomeSources,
        allocations,
        linkedWallets,
        debts,
        totalIncome,
        totalAllocated,
        unallocatedAmount,
      ];
}
