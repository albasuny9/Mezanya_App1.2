import 'dart:convert';

import 'package:mezanya/core/constants/storage_keys.dart';
import 'package:mezanya/features/lent/data/data_sources/abstract/lent_local_data_source.dart';
import 'package:mezanya/features/lent/data/models/lent_record_model.dart';
import 'package:mezanya/features/lent/domain/entities/lent_record_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LentSharedPrefsDataSource implements LentLocalDataSource {
  LentSharedPrefsDataSource(this._prefs);

  final SharedPreferences _prefs;

  @override
  Future<List<LentRecordEntity>> getLentRecords() async {
    final raw = _prefs.getString(StorageKeys.lentRecords);
    if (raw == null || raw.isEmpty) return [];

    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map(
          (item) => LentRecordModel.fromJson(item as Map<String, dynamic>),
        )
        .toList();
  }

  @override
  Future<void> saveLentRecords(List<LentRecordEntity> records) async {
    final encoded = jsonEncode(
      records.map((r) => LentRecordModel.fromEntity(r).toJson()).toList(),
    );
    await _prefs.setString(StorageKeys.lentRecords, encoded);
  }
}
