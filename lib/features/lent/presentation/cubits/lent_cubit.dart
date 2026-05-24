import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mezanya/features/lent/domain/use_cases/add_lent_entry_use_case.dart';
import 'package:mezanya/features/lent/domain/use_cases/add_lent_record_use_case.dart';
import 'package:mezanya/features/lent/domain/use_cases/postpone_lent_entry_use_case.dart';
import 'package:mezanya/features/lent/domain/use_cases/settle_lent_entry_use_case.dart';
import 'package:mezanya/features/lent/domain/use_cases/write_off_lent_entry_use_case.dart';
import 'package:mezanya/features/lent/domain/repositories/lent_repository.dart';
import 'package:mezanya/features/lent/presentation/cubits/lent_state.dart';

class LentCubit extends Cubit<LentState> {
  LentCubit({
    required LentRepository lentRepository,
    required AddLentRecordUseCase addLentRecordUseCase,
    required AddLentEntryUseCase addLentEntryUseCase,
    required SettleLentEntryUseCase settleLentEntryUseCase,
    required WriteOffLentEntryUseCase writeOffLentEntryUseCase,
    required PostponeLentEntryUseCase postponeLentEntryUseCase,
  })  : _lentRepository = lentRepository,
        _addLentRecordUseCase = addLentRecordUseCase,
        _addLentEntryUseCase = addLentEntryUseCase,
        _settleLentEntryUseCase = settleLentEntryUseCase,
        _writeOffLentEntryUseCase = writeOffLentEntryUseCase,
        _postponeLentEntryUseCase = postponeLentEntryUseCase,
        super(const LentInitial());

  final LentRepository _lentRepository;
  final AddLentRecordUseCase _addLentRecordUseCase;
  final AddLentEntryUseCase _addLentEntryUseCase;
  final SettleLentEntryUseCase _settleLentEntryUseCase;
  final WriteOffLentEntryUseCase _writeOffLentEntryUseCase;
  final PostponeLentEntryUseCase _postponeLentEntryUseCase;

  Future<void> loadLentRecords() async {
    emit(const LentLoading());
    try {
      final records = await _lentRepository.getLentRecords();
      emit(LentLoaded(records));
    } catch (e) {
      emit(LentError(e.toString()));
    }
  }

  Future<void> addRecord(AddLentRecordParams params) async {
    try {
      await _addLentRecordUseCase(params);
      await loadLentRecords();
    } catch (e) {
      emit(LentError(e.toString()));
    }
  }

  Future<void> addEntry(AddLentEntryParams params) async {
    try {
      await _addLentEntryUseCase(params);
      await loadLentRecords();
    } catch (e) {
      emit(LentError(e.toString()));
    }
  }

  Future<void> settleEntry(SettleLentEntryParams params) async {
    try {
      await _settleLentEntryUseCase(params);
      await loadLentRecords();
    } catch (e) {
      emit(LentError(e.toString()));
    }
  }

  Future<void> writeOffEntry(WriteOffLentEntryParams params) async {
    try {
      await _writeOffLentEntryUseCase(params);
      await loadLentRecords();
    } catch (e) {
      emit(LentError(e.toString()));
    }
  }

  Future<void> postponeEntry(PostponeLentEntryParams params) async {
    try {
      await _postponeLentEntryUseCase(params);
      await loadLentRecords();
    } catch (e) {
      emit(LentError(e.toString()));
    }
  }
}
