import 'dart:convert';

import 'package:mezanya/core/constants/storage_keys.dart';
import 'package:mezanya/features/goals/data/data_sources/abstract/goal_local_data_source.dart';
import 'package:mezanya/features/goals/data/models/goal_model.dart';
import 'package:mezanya/features/goals/domain/entities/goal_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GoalSharedPrefsDataSource implements GoalLocalDataSource {
  GoalSharedPrefsDataSource(this._prefs);

  final SharedPreferences _prefs;

  @override
  Future<List<GoalEntity>> getGoals() async {
    final raw = _prefs.getString(StorageKeys.goals);
    if (raw == null || raw.isEmpty) return [];

    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((item) => GoalModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> saveGoals(List<GoalEntity> goals) async {
    final encoded = jsonEncode(
      goals.map((g) => GoalModel.fromEntity(g).toJson()).toList(),
    );
    await _prefs.setString(StorageKeys.goals, encoded);
  }
}
