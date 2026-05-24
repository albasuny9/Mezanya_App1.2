import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mezanya/features/goals/domain/entities/goal_entity.dart';
import 'package:mezanya/features/goals/domain/use_cases/add_goal_use_case.dart';
import 'package:mezanya/features/goals/domain/use_cases/delete_goal_use_case.dart';
import 'package:mezanya/features/goals/domain/use_cases/get_goals_use_case.dart';
import 'package:mezanya/features/goals/domain/use_cases/update_goal_use_case.dart';
import 'package:mezanya/features/goals/presentation/cubits/goal_state.dart';

class GoalCubit extends Cubit<GoalState> {
  GoalCubit({
    required GetGoalsUseCase getGoalsUseCase,
    required AddGoalUseCase addGoalUseCase,
    required UpdateGoalUseCase updateGoalUseCase,
    required DeleteGoalUseCase deleteGoalUseCase,
  })  : _getGoalsUseCase = getGoalsUseCase,
        _addGoalUseCase = addGoalUseCase,
        _updateGoalUseCase = updateGoalUseCase,
        _deleteGoalUseCase = deleteGoalUseCase,
        super(const GoalInitial());

  final GetGoalsUseCase _getGoalsUseCase;
  final AddGoalUseCase _addGoalUseCase;
  final UpdateGoalUseCase _updateGoalUseCase;
  final DeleteGoalUseCase _deleteGoalUseCase;

  Future<void> loadGoals() async {
    emit(const GoalLoading());
    try {
      final goals = await _getGoalsUseCase();
      emit(GoalLoaded(goals));
    } catch (e) {
      emit(GoalError(e.toString()));
    }
  }

  Future<void> addGoal(GoalEntity goal) async {
    try {
      await _addGoalUseCase(goal);
      await loadGoals();
    } catch (e) {
      emit(GoalError(e.toString()));
    }
  }

  Future<void> updateGoal(GoalEntity goal) async {
    try {
      await _updateGoalUseCase(goal);
      await loadGoals();
    } catch (e) {
      emit(GoalError(e.toString()));
    }
  }

  Future<void> deleteGoal(String goalId) async {
    try {
      await _deleteGoalUseCase(goalId);
      await loadGoals();
    } catch (e) {
      emit(GoalError(e.toString()));
    }
  }
}
