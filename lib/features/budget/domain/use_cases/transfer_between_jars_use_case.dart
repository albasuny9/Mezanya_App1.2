import 'package:mezanya/features/budget/domain/entities/budget_setup_entity.dart';
import 'package:mezanya/features/budget/domain/repositories/budget_repository.dart';

class TransferBetweenJarsParams {
  const TransferBetweenJarsParams({
    required this.fromJarId,
    required this.toJarId,
    required this.amount,
  });

  final String fromJarId;
  final String toJarId;
  final double amount;
}

class TransferBetweenJarsUseCase {
  const TransferBetweenJarsUseCase(this._repository);

  final BudgetRepository _repository;

  Future<BudgetSetupEntity> call(TransferBetweenJarsParams params) async {
    if (params.amount <= 0) {
      throw ArgumentError('Transfer amount must be positive');
    }
    if (params.fromJarId == params.toJarId) {
      throw ArgumentError('Cannot transfer to the same jar');
    }

    final budget = await _repository.getBudgetSetup();
    final fromJar =
        budget.linkedWallets.firstWhere((j) => j.id == params.fromJarId);
    if (fromJar.balance < params.amount) {
      throw StateError('Insufficient balance in source jar');
    }

    final linkedWallets = budget.linkedWallets.map((jar) {
      if (jar.id == params.fromJarId) {
        return jar.copyWith(balance: jar.balance - params.amount);
      }
      if (jar.id == params.toJarId) {
        return jar.copyWith(balance: jar.balance + params.amount);
      }
      return jar;
    }).toList();

    final updated = budget.copyWith(linkedWallets: linkedWallets);
    await _repository.saveBudgetSetup(updated);
    return updated;
  }
}
