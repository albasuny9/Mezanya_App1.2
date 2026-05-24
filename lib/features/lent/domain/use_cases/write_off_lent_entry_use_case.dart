import 'package:mezanya/features/lent/domain/repositories/lent_repository.dart';

class WriteOffLentEntryParams {
  const WriteOffLentEntryParams({
    required this.recordId,
    required this.entryId,
  });

  final String recordId;
  final String entryId;
}

class WriteOffLentEntryUseCase {
  const WriteOffLentEntryUseCase(this._lentRepository);

  final LentRepository _lentRepository;

  Future<void> call(WriteOffLentEntryParams params) async {
    final records = await _lentRepository.getLentRecords();
    final recordIndex = records.indexWhere((r) => r.id == params.recordId);
    if (recordIndex == -1) throw StateError('Lent record not found');

    final record = records[recordIndex];
    final entryIndex = record.entries.indexWhere((e) => e.id == params.entryId);
    if (entryIndex == -1) throw StateError('Lent entry not found');

    final updatedEntries = [...record.entries];
    updatedEntries[entryIndex] =
        updatedEntries[entryIndex].copyWith(isSettled: true);
    final allSettled = updatedEntries.every((e) => e.isSettled);
    records[recordIndex] = record.copyWith(
      entries: updatedEntries,
      isSettled: allSettled,
    );
    await _lentRepository.saveLentRecords(records);
  }
}
