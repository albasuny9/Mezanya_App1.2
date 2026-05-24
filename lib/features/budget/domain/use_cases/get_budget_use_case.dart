import 'package:mezanya/features/budget/domain/entities/budget_setup_entity.dart';
import 'package:mezanya/features/budget/domain/repositories/budget_repository.dart';

class GetBudgetUseCase {
  const GetBudgetUseCase(this._repository);

  final BudgetRepository _repository;

  Future<BudgetSetupEntity> call() => _repository.getBudgetSetup();
}
