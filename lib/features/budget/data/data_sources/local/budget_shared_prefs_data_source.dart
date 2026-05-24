import 'dart:convert';

import 'package:mezanya/core/constants/storage_keys.dart';
import 'package:mezanya/features/budget/data/data_sources/abstract/budget_local_data_source.dart';
import 'package:mezanya/features/budget/data/models/budget_setup_model.dart';
import 'package:mezanya/features/budget/domain/entities/budget_setup_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BudgetSharedPrefsDataSource implements BudgetLocalDataSource {
  BudgetSharedPrefsDataSource(this._prefs);

  final SharedPreferences _prefs;

  @override
  Future<BudgetSetupEntity> getBudgetSetup() async {
    final raw = _prefs.getString(StorageKeys.budgetSetup);
    if (raw == null || raw.isEmpty) {
      return BudgetSetupModel.empty();
    }
    return BudgetSetupModel.fromJson(
      jsonDecode(raw) as Map<String, dynamic>,
    );
  }

  @override
  Future<void> saveBudgetSetup(BudgetSetupEntity budget) async {
    final encoded = jsonEncode(BudgetSetupModel.fromEntity(budget).toJson());
    await _prefs.setString(StorageKeys.budgetSetup, encoded);
  }

  @override
  Future<Map<String, BudgetSetupEntity>> getCycleSnapshots() async {
    final raw = _prefs.getString(StorageKeys.cycleSnapshots);
    if (raw == null || raw.isEmpty) return {};

    final map = jsonDecode(raw) as Map<String, dynamic>;
    return map.map(
      (key, value) => MapEntry(
        key,
        BudgetSetupModel.fromJson(value as Map<String, dynamic>),
      ),
    );
  }

  @override
  Future<void> saveCycleSnapshots(
    Map<String, BudgetSetupEntity> snapshots,
  ) async {
    final encoded = jsonEncode(
      snapshots.map(
        (key, value) =>
            MapEntry(key, BudgetSetupModel.fromEntity(value).toJson()),
      ),
    );
    await _prefs.setString(StorageKeys.cycleSnapshots, encoded);
  }

  @override
  Future<BudgetSetupEntity?> getCycleSnapshot(String cycleKey) async {
    final snapshots = await getCycleSnapshots();
    return snapshots[cycleKey];
  }

  @override
  Future<void> saveCycleSnapshot(
    String cycleKey,
    BudgetSetupEntity budget,
  ) async {
    final snapshots = await getCycleSnapshots();
    snapshots[cycleKey] = budget;
    await saveCycleSnapshots(snapshots);
  }
}
