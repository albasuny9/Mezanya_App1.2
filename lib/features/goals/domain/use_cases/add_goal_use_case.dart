import 'package:mezanya/features/goals/domain/entities/goal_entity.dart';
import 'package:mezanya/features/goals/domain/repositories/goal_repository.dart';

class AddGoalUseCase {
  const AddGoalUseCase(this._repository);

  final GoalRepository _repository;

  Future<void> call(GoalEntity goal) async {
    final goals = await _repository.getGoals();
    await _repository.saveGoals([...goals, goal]);
  }
}
