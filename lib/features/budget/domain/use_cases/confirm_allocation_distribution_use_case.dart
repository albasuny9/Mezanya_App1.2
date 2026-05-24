import 'package:mezanya/features/budget/domain/entities/budget_setup_entity.dart';
import 'package:mezanya/features/budget/domain/repositories/budget_repository.dart';

class ConfirmAllocationDistributionParams {
  const ConfirmAllocationDistributionParams({
    required this.allocationId,
    required this.amount,
  });

  final String allocationId;
  final double amount;
}

class ConfirmAllocationDistributionUseCase {
  const ConfirmAllocationDistributionUseCase(this._repository);

  final BudgetRepository _repository;

  Future<BudgetSetupEntity> call(
    ConfirmAllocationDistributionParams params,
  ) async {
    final budget = await _repository.getBudgetSetup();
    final allocations = budget.allocations.map((allocation) {
      if (allocation.id != params.allocationId) return allocation;
      return allocation.copyWith(
        balance: allocation.balance + params.amount,
        pendingDistribution: 0,
        pendingDistributionSourceId: '',
      );
    }).toList();

    final updated = budget.copyWith(allocations: allocations);
    await _repository.saveBudgetSetup(updated);
    return updated;
  }
}
