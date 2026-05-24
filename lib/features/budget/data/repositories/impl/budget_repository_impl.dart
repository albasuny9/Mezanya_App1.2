import 'package:mezanya/features/budget/data/data_sources/abstract/budget_local_data_source.dart';
import 'package:mezanya/features/budget/domain/entities/budget_setup_entity.dart';
import 'package:mezanya/features/budget/domain/repositories/budget_repository.dart';

class BudgetRepositoryImpl implements BudgetRepository {
  BudgetRepositoryImpl(this._localDataSource);

  final BudgetLocalDataSource _localDataSource;

  @override
  Future<BudgetSetupEntity> getBudgetSetup() =>
      _localDataSource.getBudgetSetup();

  @override
  Future<void> saveBudgetSetup(BudgetSetupEntity budget) =>
      _localDataSource.saveBudgetSetup(budget);

  @override
  Future<Map<String, BudgetSetupEntity>> getCycleSnapshots() =>
      _localDataSource.getCycleSnapshots();

  @override
  Future<BudgetSetupEntity?> getCycleSnapshot(String cycleKey) =>
      _localDataSource.getCycleSnapshot(cycleKey);

  @override
  Future<void> saveCycleSnapshot(String cycleKey, BudgetSetupEntity budget) =>
      _localDataSource.saveCycleSnapshot(cycleKey, budget);
}
