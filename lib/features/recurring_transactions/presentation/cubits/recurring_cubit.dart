import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mezanya/features/recurring_transactions/domain/entities/recurring_transaction_entity.dart';
import 'package:mezanya/features/recurring_transactions/domain/use_cases/add_recurring_use_case.dart';
import 'package:mezanya/features/recurring_transactions/domain/use_cases/delete_recurring_use_case.dart';
import 'package:mezanya/features/recurring_transactions/domain/use_cases/get_recurring_transactions_use_case.dart';
import 'package:mezanya/features/recurring_transactions/domain/use_cases/process_auto_recurring_use_case.dart';
import 'package:mezanya/features/recurring_transactions/domain/use_cases/update_recurring_use_case.dart';
import 'package:mezanya/features/recurring_transactions/presentation/cubits/recurring_state.dart';

class RecurringCubit extends Cubit<RecurringState> {
  RecurringCubit({
    required GetRecurringTransactionsUseCase getRecurringTransactionsUseCase,
    required AddRecurringUseCase addRecurringUseCase,
    required UpdateRecurringUseCase updateRecurringUseCase,
    required DeleteRecurringUseCase deleteRecurringUseCase,
    required ProcessAutoRecurringUseCase processAutoRecurringUseCase,
  })  : _getRecurringTransactionsUseCase = getRecurringTransactionsUseCase,
        _addRecurringUseCase = addRecurringUseCase,
        _updateRecurringUseCase = updateRecurringUseCase,
        _deleteRecurringUseCase = deleteRecurringUseCase,
        _processAutoRecurringUseCase = processAutoRecurringUseCase,
        super(const RecurringInitial());

  final GetRecurringTransactionsUseCase _getRecurringTransactionsUseCase;
  final AddRecurringUseCase _addRecurringUseCase;
  final UpdateRecurringUseCase _updateRecurringUseCase;
  final DeleteRecurringUseCase _deleteRecurringUseCase;
  final ProcessAutoRecurringUseCase _processAutoRecurringUseCase;

  Future<void> loadRecurring() async {
    emit(const RecurringLoading());
    try {
      final items = await _getRecurringTransactionsUseCase();
      emit(RecurringLoaded(items));
    } catch (e) {
      emit(RecurringError(e.toString()));
    }
  }

  Future<void> addRecurring(RecurringTransactionEntity recurring) async {
    try {
      await _addRecurringUseCase(recurring);
      await loadRecurring();
    } catch (e) {
      emit(RecurringError(e.toString()));
    }
  }

  Future<void> updateRecurring(RecurringTransactionEntity recurring) async {
    try {
      await _updateRecurringUseCase(recurring);
      await loadRecurring();
    } catch (e) {
      emit(RecurringError(e.toString()));
    }
  }

  Future<void> deleteRecurring(String id) async {
    try {
      await _deleteRecurringUseCase(id);
      await loadRecurring();
    } catch (e) {
      emit(RecurringError(e.toString()));
    }
  }

  Future<int> processAutoRecurring(DateTime now) async {
    try {
      final count = await _processAutoRecurringUseCase(now);
      await loadRecurring();
      return count;
    } catch (e) {
      emit(RecurringError(e.toString()));
      return 0;
    }
  }
}
