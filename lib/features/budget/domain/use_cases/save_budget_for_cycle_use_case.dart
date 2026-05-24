import 'package:mezanya/features/budget/domain/entities/budget_setup_entity.dart';
import 'package:mezanya/features/budget/domain/repositories/budget_repository.dart';

class SaveBudgetForCycleParams {
  const SaveBudgetForCycleParams({
    required this.cycleKey,
    required this.budget,
  });

  final String cycleKey;
  final BudgetSetupEntity budget;
}

class SaveBudgetForCycleUseCase {
  const SaveBudgetForCycleUseCase(this._repository);

  final BudgetRepository _repository;

  Future<void> call(SaveBudgetForCycleParams params) =>
      _repository.saveCycleSnapshot(params.cycleKey, params.budget);
}
