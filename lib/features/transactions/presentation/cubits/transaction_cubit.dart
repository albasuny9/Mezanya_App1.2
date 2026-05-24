import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mezanya/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:mezanya/features/transactions/domain/use_cases/add_transaction_use_case.dart';
import 'package:mezanya/features/transactions/domain/use_cases/delete_transaction_use_case.dart';
import 'package:mezanya/features/transactions/domain/use_cases/get_transactions_in_cycle_use_case.dart';
import 'package:mezanya/features/transactions/domain/use_cases/update_transaction_use_case.dart';
import 'package:mezanya/features/transactions/presentation/cubits/transaction_state.dart';

class TransactionCubit extends Cubit<TransactionState> {
  TransactionCubit({
    required TransactionRepository transactionRepository,
    required AddTransactionUseCase addTransactionUseCase,
    required DeleteTransactionUseCase deleteTransactionUseCase,
    required UpdateTransactionUseCase updateTransactionUseCase,
    required GetTransactionsInCycleUseCase getTransactionsInCycleUseCase,
  })  : _transactionRepository = transactionRepository,
        _addTransactionUseCase = addTransactionUseCase,
        _deleteTransactionUseCase = deleteTransactionUseCase,
        _updateTransactionUseCase = updateTransactionUseCase,
        _getTransactionsInCycleUseCase = getTransactionsInCycleUseCase,
        super(const TransactionInitial());

  final TransactionRepository _transactionRepository;
  final AddTransactionUseCase _addTransactionUseCase;
  final DeleteTransactionUseCase _deleteTransactionUseCase;
  final UpdateTransactionUseCase _updateTransactionUseCase;
  final GetTransactionsInCycleUseCase _getTransactionsInCycleUseCase;

  Future<void> loadTransactionsInCycle(
    GetTransactionsInCycleParams params,
  ) async {
    emit(const TransactionLoading());
    try {
      final transactions = await _getTransactionsInCycleUseCase(params);
      emit(TransactionLoaded(transactions));
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }

  Future<void> loadAllTransactions() async {
    emit(const TransactionLoading());
    try {
      final transactions = await _transactionRepository.getTransactions();
      final filtered = transactions
          .where((tx) => tx.transferType != 'wallet-to-wallet')
          .toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
      emit(TransactionLoaded(filtered));
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }

  Future<void> addTransaction(AddTransactionParams params) async {
    try {
      await _addTransactionUseCase(params);
      await loadAllTransactions();
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }

  Future<void> deleteTransaction(String transactionId) async {
    try {
      await _deleteTransactionUseCase(transactionId);
      await loadAllTransactions();
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }

  Future<void> updateTransaction(UpdateTransactionParams params) async {
    try {
      await _updateTransactionUseCase(params);
      await loadAllTransactions();
    } catch (e) {
      emit(TransactionError(e.toString()));
    }
  }
}
