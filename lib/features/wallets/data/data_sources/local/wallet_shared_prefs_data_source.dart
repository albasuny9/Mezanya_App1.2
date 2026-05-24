import 'dart:convert';

import 'package:mezanya/core/constants/storage_keys.dart';
import 'package:mezanya/features/wallets/data/data_sources/abstract/wallet_local_data_source.dart';
import 'package:mezanya/features/wallets/data/models/wallet_model.dart';
import 'package:mezanya/features/wallets/data/models/wallet_transfer_model.dart';
import 'package:mezanya/features/wallets/domain/entities/wallet_entity.dart';
import 'package:mezanya/features/wallets/domain/entities/wallet_transfer_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WalletSharedPrefsDataSource implements WalletLocalDataSource {
  WalletSharedPrefsDataSource(this._prefs);

  final SharedPreferences _prefs;

  @override
  Future<List<WalletEntity>> getWallets() async {
    final raw = _prefs.getString(StorageKeys.wallets);
    if (raw == null || raw.isEmpty) return [];

    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((item) => WalletModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> saveWallets(List<WalletEntity> wallets) async {
    final encoded = jsonEncode(
      wallets.map((w) => WalletModel.fromEntity(w).toJson()).toList(),
    );
    await _prefs.setString(StorageKeys.wallets, encoded);
  }

  @override
  Future<List<WalletTransferEntity>> getWalletTransfers() async {
    final raw = _prefs.getString(StorageKeys.walletTransfers);
    if (raw == null || raw.isEmpty) return [];

    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map(
          (item) =>
              WalletTransferModel.fromJson(item as Map<String, dynamic>),
        )
        .toList();
  }

  @override
  Future<void> saveWalletTransfers(
    List<WalletTransferEntity> transfers,
  ) async {
    final encoded = jsonEncode(
      transfers
          .map((t) => WalletTransferModel.fromEntity(t).toJson())
          .toList(),
    );
    await _prefs.setString(StorageKeys.walletTransfers, encoded);
  }
}
