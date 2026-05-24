import 'package:mezanya/features/budget/domain/entities/budget_setup_entity.dart';
import 'package:mezanya/features/budget/domain/entities/linked_wallet_entity.dart';
import 'package:mezanya/features/budget/domain/repositories/budget_repository.dart';

class UpdateJarWalletSourcesParams {
  const UpdateJarWalletSourcesParams({
    required this.jarId,
    required this.walletSources,
  });

  final String jarId;
  final List<JarWalletSource> walletSources;
}

class UpdateJarWalletSourcesUseCase {
  const UpdateJarWalletSourcesUseCase(this._repository);

  final BudgetRepository _repository;

  Future<BudgetSetupEntity> call(UpdateJarWalletSourcesParams params) async {
    final budget = await _repository.getBudgetSetup();
    final jar = budget.linkedWallets.firstWhere(
      (j) => j.id == params.jarId,
      orElse: () => throw StateError('Jar not found'),
    );

    final totalSources =
        params.walletSources.fold<double>(0, (sum, s) => sum + s.amount);
    if (totalSources > jar.balance) {
      throw StateError('Wallet sources total exceeds jar balance');
    }

    final linkedWallets = budget.linkedWallets.map((item) {
      if (item.id != params.jarId) return item;
      return item.copyWith(walletSources: params.walletSources);
    }).toList();

    final updated = budget.copyWith(linkedWallets: linkedWallets);
    await _repository.saveBudgetSetup(updated);
    return updated;
  }
}
