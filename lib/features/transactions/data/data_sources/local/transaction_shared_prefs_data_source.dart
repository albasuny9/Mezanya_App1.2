import 'dart:convert';

import 'package:mezanya/core/constants/storage_keys.dart';
import 'package:mezanya/features/transactions/data/data_sources/abstract/transaction_local_data_source.dart';
import 'package:mezanya/features/transactions/data/models/transaction_model.dart';
import 'package:mezanya/features/transactions/domain/entities/transaction_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TransactionSharedPrefsDataSource implements TransactionLocalDataSource {
  TransactionSharedPrefsDataSource(this._prefs);

  final SharedPreferences _prefs;

  @override
  Future<List<TransactionEntity>> getTransactions() async {
    final raw = _prefs.getString(StorageKeys.transactions);
    if (raw == null || raw.isEmpty) return [];

    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map(
          (item) =>
              TransactionModel.fromJson(item as Map<String, dynamic>),
        )
        .toList();
  }

  @override
  Future<void> saveTransactions(List<TransactionEntity> transactions) async {
    final encoded = jsonEncode(
      transactions
          .map((t) => TransactionModel.fromEntity(t).toJson())
          .toList(),
    );
    await _prefs.setString(StorageKeys.transactions, encoded);
  }
}
