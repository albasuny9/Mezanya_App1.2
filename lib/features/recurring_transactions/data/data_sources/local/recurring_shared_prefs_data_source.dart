import 'dart:convert';

import 'package:mezanya/core/constants/storage_keys.dart';
import 'package:mezanya/features/recurring_transactions/data/data_sources/abstract/recurring_local_data_source.dart';
import 'package:mezanya/features/recurring_transactions/data/models/recurring_transaction_model.dart';
import 'package:mezanya/features/recurring_transactions/domain/entities/recurring_transaction_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RecurringSharedPrefsDataSource implements RecurringLocalDataSource {
  RecurringSharedPrefsDataSource(this._prefs);

  final SharedPreferences _prefs;

  @override
  Future<List<RecurringTransactionEntity>> getRecurringTransactions() async {
    final raw = _prefs.getString(StorageKeys.recurringTransactions);
    if (raw == null || raw.isEmpty) return [];

    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map(
          (item) => RecurringTransactionModel.fromJson(
            item as Map<String, dynamic>,
          ),
        )
        .toList();
  }

  @override
  Future<void> saveRecurringTransactions(
    List<RecurringTransactionEntity> items,
  ) async {
    final encoded = jsonEncode(
      items
          .map((r) => RecurringTransactionModel.fromEntity(r).toJson())
          .toList(),
    );
    await _prefs.setString(StorageKeys.recurringTransactions, encoded);
  }
}
