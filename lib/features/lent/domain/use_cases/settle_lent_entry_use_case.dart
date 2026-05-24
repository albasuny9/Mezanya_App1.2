import 'package:mezanya/features/lent/domain/repositories/lent_repository.dart';
import 'package:mezanya/features/transactions/domain/entities/transaction_entity.dart';
import 'package:mezanya/features/transactions/domain/use_cases/add_transaction_use_case.dart';
import 'package:uuid/uuid.dart';

class SettleLentEntryParams {
  const SettleLentEntryParams({
    required this.recordId,
    required this.entryId,
    required this.settledAt,
  });

  final String recordId;
  final String entryId;
  final DateTime settledAt;
}

class SettleLentEntryUseCase {
  const SettleLentEntryUseCase(
    this._lentRepository,
    this._addTransactionUseCase,
  );

  final LentRepository _lentRepository;
  final AddTransactionUseCase _addTransactionUseCase;

  Future<void> call(SettleLentEntryParams params) async {
    final records = await _lentRepository.getLentRecords();
    final recordIndex = records.indexWhere((r) => r.id == params.recordId);
    if (recordIndex == -1) throw StateError('Lent record not found');

    final record = records[recordIndex];
    final entryIndex = record.entries.indexWhere((e) => e.id == params.entryId);
    if (entryIndex == -1) throw StateError('Lent entry not found');

    final entry = record.entries[entryIndex];
    if (entry.isSettled) return;

    final txType = record.direction == 'lent' ? 'income' : 'expense';
    await _addTransactionUseCase(
      AddTransactionParams(
        transaction: TransactionEntity(
          id: const Uuid().v4(),
          walletId: record.walletId,
          amount: entry.amount,
          type: txType,
          createdAt: params.settledAt,
          notes: 'تسوية سلف: ${record.personName}',
        ),
      ),
    );

    final updatedEntries = [...record.entries];
    updatedEntries[entryIndex] = entry.copyWith(isSettled: true);
    final allSettled = updatedEntries.every((e) => e.isSettled);
    records[recordIndex] = record.copyWith(
      entries: updatedEntries,
      isSettled: allSettled,
    );
    await _lentRepository.saveLentRecords(records);
  }
}
