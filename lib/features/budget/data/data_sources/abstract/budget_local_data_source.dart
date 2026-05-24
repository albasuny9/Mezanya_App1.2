import 'package:mezanya/features/budget/domain/entities/budget_setup_entity.dart';

abstract class BudgetLocalDataSource {
  Future<BudgetSetupEntity> getBudgetSetup();

  Future<void> saveBudgetSetup(BudgetSetupEntity budget);

  Future<Map<String, BudgetSetupEntity>> getCycleSnapshots();

  Future<void> saveCycleSnapshots(Map<String, BudgetSetupEntity> snapshots);

  Future<BudgetSetupEntity?> getCycleSnapshot(String cycleKey);

  Future<void> saveCycleSnapshot(String cycleKey, BudgetSetupEntity budget);
}
