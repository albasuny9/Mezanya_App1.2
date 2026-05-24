import 'package:mezanya/features/lent/domain/repositories/lent_repository.dart';

class PostponeLentEntryParams {
  const PostponeLentEntryParams({
    required this.recordId,
    required this.entryId,
    required this.newExpectedReturnDate,
  });

  final String recordId;
  final String entryId;
  final DateTime newExpectedReturnDate;
}

class PostponeLentEntryUseCase {
  const PostponeLentEntryUseCase(this._lentRepository);

  final LentRepository _lentRepository;

  Future<void> call(PostponeLentEntryParams params) async {
    final records = await _lentRepository.getLentRecords();
    final recordIndex = records.indexWhere((r) => r.id == params.recordId);
    if (recordIndex == -1) throw StateError('Lent record not found');

    final record = records[recordIndex];
    final entryIndex = record.entries.indexWhere((e) => e.id == params.entryId);
    if (entryIndex == -1) throw StateError('Lent entry not found');

    final updatedEntries = [...record.entries];
    updatedEntries[entryIndex] = updatedEntries[entryIndex].copyWith(
      expectedReturnDate: params.newExpectedReturnDate,
    );
    records[recordIndex] = record.copyWith(entries: updatedEntries);
    await _lentRepository.saveLentRecords(records);
  }
}
