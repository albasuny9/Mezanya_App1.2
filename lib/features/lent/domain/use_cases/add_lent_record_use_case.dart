import 'package:mezanya/features/lent/domain/entities/lent_entry_entity.dart';
import 'package:mezanya/features/lent/domain/entities/lent_record_entity.dart';
import 'package:mezanya/features/lent/domain/repositories/lent_repository.dart';
import 'package:mezanya/features/transactions/domain/entities/transaction_entity.dart';
import 'package:mezanya/features/transactions/domain/use_cases/add_transaction_use_case.dart';
import 'package:uuid/uuid.dart';

class AddLentRecordParams {
  const AddLentRecordParams({
    required this.record,
    required this.initialEntry,
  });

  final LentRecordEntity record;
  final LentEntryEntity initialEntry;
}

class AddLentRecordUseCase {
  const AddLentRecordUseCase(
    this._lentRepository,
    this._addTransactionUseCase,
  );

  final LentRepository _lentRepository;
  final AddTransactionUseCase _addTransactionUseCase;

  Future<void> call(AddLentRecordParams params) async {
    final txType = params.record.direction == 'lent' ? 'expense' : 'income';
    final tx = TransactionEntity(
      id: const Uuid().v4(),
      walletId: params.record.walletId,
      amount: params.initialEntry.amount,
      type: txType,
      createdAt: params.initialEntry.lentDate,
      notes: 'سلف: ${params.record.personName}',
    );
    await _addTransactionUseCase(AddTransactionParams(transaction: tx));

    final records = await _lentRepository.getLentRecords();
    await _lentRepository.saveLentRecords([
      ...records,
      params.record.copyWith(entries: [params.initialEntry]),
    ]);
  }
}
