import 'package:mezanya/features/budget/domain/entities/budget_setup_entity.dart';

class WalletReservationService {
  double physicalReserved(BudgetSetupEntity budget, String walletId) {
    var total = 0.0;
    for (final jar in budget.linkedWallets) {
      final hasPhysicalFunding = jar.funding.any((f) => f.isPhysical);
      if (!hasPhysicalFunding) continue;

      for (final source in jar.walletSources) {
        if (source.walletId == walletId) {
          total += source.amount;
        }
      }
    }
    return total;
  }

  Map<String, double> virtualLabels(BudgetSetupEntity budget, String walletId) {
    final labels = <String, double>{};
    for (final jar in budget.linkedWallets) {
      final isVirtual = jar.funding.every((f) => !f.isPhysical);
      if (!isVirtual) continue;

      for (final source in jar.walletSources) {
        if (source.walletId == walletId) {
          labels[jar.name] = (labels[jar.name] ?? 0) + source.amount;
        }
      }
    }
    return labels;
  }

  Map<String, double> allocationLabels(
    BudgetSetupEntity budget,
    String walletId,
  ) {
    final labels = <String, double>{};
    for (final allocation in budget.allocations) {
      final amount = allocation.walletBalances[walletId];
      if (amount != null && amount > 0) {
        labels[allocation.name] = amount;
      }
    }
    return labels;
  }
}
