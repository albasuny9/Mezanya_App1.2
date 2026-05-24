import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mezanya/features/budget/domain/entities/budget_setup_entity.dart';
import 'package:mezanya/features/budget/domain/repositories/budget_repository.dart';
import 'package:mezanya/features/budget/domain/use_cases/get_budget_use_case.dart';
import 'package:mezanya/features/budget/domain/use_cases/update_budget_use_case.dart';
import 'package:mezanya/features/budget/presentation/cubits/budget_state.dart';

class BudgetCubit extends Cubit<BudgetState> {
  BudgetCubit({
    required GetBudgetUseCase getBudgetUseCase,
    required UpdateBudgetUseCase updateBudgetUseCase,
    required BudgetRepository budgetRepository,
  })  : _getBudgetUseCase = getBudgetUseCase,
        _updateBudgetUseCase = updateBudgetUseCase,
        _budgetRepository = budgetRepository,
        super(const BudgetInitial());

  final GetBudgetUseCase _getBudgetUseCase;
  final UpdateBudgetUseCase _updateBudgetUseCase;
  final BudgetRepository _budgetRepository;

  Future<void> loadBudget() async {
    emit(const BudgetLoading());
    try {
      final budget = await _getBudgetUseCase();
      final snapshots = await _budgetRepository.getCycleSnapshots();
      emit(BudgetLoaded(budget: budget, cycleSnapshots: snapshots));
    } catch (e) {
      emit(BudgetError(e.toString()));
    }
  }

  Future<void> updateBudget(BudgetSetupEntity budget) async {
    try {
      await _updateBudgetUseCase(budget);
      await loadBudget();
    } catch (e) {
      emit(BudgetError(e.toString()));
    }
  }
}
