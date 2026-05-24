import 'package:mezanya/features/wallets/data/data_sources/abstract/wallet_local_data_source.dart';
import 'package:mezanya/features/wallets/domain/entities/wallet_entity.dart';
import 'package:mezanya/features/wallets/domain/entities/wallet_transfer_entity.dart';
import 'package:mezanya/features/wallets/domain/repositories/wallet_repository.dart';

class WalletRepositoryImpl implements WalletRepository {
  WalletRepositoryImpl(this._localDataSource);

  final WalletLocalDataSource _localDataSource;

  @override
  Future<List<WalletEntity>> getWallets() => _localDataSource.getWallets();

  @override
  Future<void> saveWallets(List<WalletEntity> wallets) =>
      _localDataSource.saveWallets(wallets);

  @override
  Future<List<WalletTransferEntity>> getWalletTransfers() =>
      _localDataSource.getWalletTransfers();

  @override
  Future<void> saveWalletTransfers(List<WalletTransferEntity> transfers) =>
      _localDataSource.saveWalletTransfers(transfers);
}
