import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mezanya/features/wallets/domain/entities/wallet_entity.dart';
import 'package:mezanya/features/wallets/domain/use_cases/add_wallet_use_case.dart';
import 'package:mezanya/features/wallets/domain/use_cases/delete_wallet_use_case.dart';
import 'package:mezanya/features/wallets/domain/use_cases/get_wallets_use_case.dart';
import 'package:mezanya/features/wallets/domain/use_cases/reorder_wallets_use_case.dart';
import 'package:mezanya/features/wallets/domain/use_cases/transfer_between_wallets_use_case.dart';
import 'package:mezanya/features/wallets/domain/use_cases/update_wallet_use_case.dart';
import 'package:mezanya/features/wallets/domain/repositories/wallet_repository.dart';
import 'package:mezanya/features/wallets/presentation/cubits/wallet_state.dart';

class WalletCubit extends Cubit<WalletState> {
  WalletCubit({
    required GetWalletsUseCase getWalletsUseCase,
    required AddWalletUseCase addWalletUseCase,
    required UpdateWalletUseCase updateWalletUseCase,
    required DeleteWalletUseCase deleteWalletUseCase,
    required ReorderWalletsUseCase reorderWalletsUseCase,
    required TransferBetweenWalletsUseCase transferBetweenWalletsUseCase,
    required WalletRepository walletRepository,
  })  : _getWalletsUseCase = getWalletsUseCase,
        _addWalletUseCase = addWalletUseCase,
        _updateWalletUseCase = updateWalletUseCase,
        _deleteWalletUseCase = deleteWalletUseCase,
        _reorderWalletsUseCase = reorderWalletsUseCase,
        _transferBetweenWalletsUseCase = transferBetweenWalletsUseCase,
        _walletRepository = walletRepository,
        super(const WalletInitial());

  final GetWalletsUseCase _getWalletsUseCase;
  final AddWalletUseCase _addWalletUseCase;
  final UpdateWalletUseCase _updateWalletUseCase;
  final DeleteWalletUseCase _deleteWalletUseCase;
  final ReorderWalletsUseCase _reorderWalletsUseCase;
  final TransferBetweenWalletsUseCase _transferBetweenWalletsUseCase;
  final WalletRepository _walletRepository;

  Future<void> loadWallets() async {
    emit(const WalletLoading());
    try {
      final wallets = await _getWalletsUseCase();
      final transfers = await _walletRepository.getWalletTransfers();
      emit(WalletLoaded(wallets: wallets, transfers: transfers));
    } catch (e) {
      emit(WalletError(e.toString()));
    }
  }

  Future<void> addWallet(WalletEntity wallet) async {
    try {
      await _addWalletUseCase(wallet);
      await loadWallets();
    } catch (e) {
      emit(WalletError(e.toString()));
    }
  }

  Future<void> updateWallet(WalletEntity wallet) async {
    try {
      await _updateWalletUseCase(wallet);
      await loadWallets();
    } catch (e) {
      emit(WalletError(e.toString()));
    }
  }

  Future<void> deleteWallet(String walletId) async {
    try {
      await _deleteWalletUseCase(walletId);
      await loadWallets();
    } catch (e) {
      emit(WalletError(e.toString()));
    }
  }

  Future<void> reorderWallets(List<WalletEntity> wallets) async {
    try {
      await _reorderWalletsUseCase(wallets);
      await loadWallets();
    } catch (e) {
      emit(WalletError(e.toString()));
    }
  }

  Future<void> transferBetweenWallets(
    TransferBetweenWalletsParams params,
  ) async {
    try {
      await _transferBetweenWalletsUseCase(params);
      await loadWallets();
    } catch (e) {
      emit(WalletError(e.toString()));
    }
  }
}
