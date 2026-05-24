import 'package:mezanya/features/budget/domain/entities/budget_setup_entity.dart';
import 'package:mezanya/features/budget/domain/entities/linked_wallet_entity.dart';
import 'package:mezanya/features/budget/domain/repositories/budget_repository.dart';
import 'package:mezanya/features/wallets/domain/repositories/wallet_repository.dart';

class ConfirmJarDistributionParams {
  const ConfirmJarDistributionParams({
    required this.jarId,
    required this.amount,
    this.walletId,
  });

  final String jarId;
  final double amount;
  final String? walletId;
}

class ConfirmJarDistributionUseCase {
  const ConfirmJarDistributionUseCase(
    this._budgetRepository,
    this._walletRepository,
  );

  final BudgetRepository _budgetRepository;
  final WalletRepository _walletRepository;

  Future<BudgetSetupEntity> call(ConfirmJarDistributionParams params) async {
    final budget = await _budgetRepository.getBudgetSetup();
    LinkedWalletEntity? targetJar;

    final linkedWallets = budget.linkedWallets.map((jar) {
      if (jar.id != params.jarId) return jar;
      targetJar = jar;
      return jar.copyWith(
        balance: jar.balance + params.amount,
        pendingDistribution: 0,
        pendingDistributionWalletId: '',
        pendingDistributionSourceId: '',
      );
    }).toList();

    if (targetJar == null) {
      throw StateError('Jar not found');
    }

    final hasPhysicalFunding = targetJar!.funding.any((f) => f.isPhysical);
    if (hasPhysicalFunding && params.walletId != null) {
      final wallets = await _walletRepository.getWallets();
      final index = wallets.indexWhere((w) => w.id == params.walletId);
      if (index == -1) {
        throw StateError('Wallet not found for physical jar deduction');
      }

      final wallet = wallets[index];
      if (wallet.balance < params.amount) {
        throw StateError('Insufficient wallet balance for physical jar');
      }

      wallets[index] = wallet.copyWith(
        balance: wallet.balance - params.amount,
      );
      await _walletRepository.saveWallets(wallets);
    }

    final updated = budget.copyWith(linkedWallets: linkedWallets);
    await _budgetRepository.saveBudgetSetup(updated);
    return updated;
  }
}
