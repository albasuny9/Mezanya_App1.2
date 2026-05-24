import 'package:mezanya/features/goals/domain/entities/goal_entity.dart';
import 'package:mezanya/features/goals/domain/repositories/goal_repository.dart';

class UpdateGoalUseCase {
  const UpdateGoalUseCase(this._repository);

  final GoalRepository _repository;

  Future<void> call(GoalEntity goal) async {
    final goals = await _repository.getGoals();
    final index = goals.indexWhere((g) => g.id == goal.id);
    if (index == -1) throw StateError('Goal not found');
    goals[index] = goal;
    await _repository.saveGoals(goals);
  }
}
