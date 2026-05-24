import 'package:mezanya/features/lent/domain/entities/lent_entry_entity.dart';
import 'package:mezanya/features/lent/domain/repositories/lent_repository.dart';
import 'package:mezanya/features/transactions/domain/entities/transaction_entity.dart';
import 'package:mezanya/features/transactions/domain/use_cases/add_transaction_use_case.dart';
import 'package:uuid/uuid.dart';

class AddLentEntryParams {
  const AddLentEntryParams({
    required this.recordId,
    required this.entry,
  });

  final String recordId;
  final LentEntryEntity entry;
}

class AddLentEntryUseCase {
  const AddLentEntryUseCase(
    this._lentRepository,
    this._addTransactionUseCase,
  );

  final LentRepository _lentRepository;
  final AddTransactionUseCase _addTransactionUseCase;

  Future<void> call(AddLentEntryParams params) async {
    final records = await _lentRepository.getLentRecords();
    final index = records.indexWhere((r) => r.id == params.recordId);
    if (index == -1) throw StateError('Lent record not found');

    final record = records[index];
    final txType = record.direction == 'lent' ? 'expense' : 'income';
    await _addTransactionUseCase(
      AddTransactionParams(
        transaction: TransactionEntity(
          id: const Uuid().v4(),
          walletId: record.walletId,
          amount: params.entry.amount,
          type: txType,
          createdAt: params.entry.lentDate,
          notes: 'سلف: ${record.personName}',
        ),
      ),
    );

    records[index] = record.copyWith(
      entries: [...record.entries, params.entry],
      isSettled: false,
    );
    await _lentRepository.saveLentRecords(records);
  }
}
