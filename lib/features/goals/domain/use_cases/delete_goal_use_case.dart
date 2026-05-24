import 'package:mezanya/features/goals/domain/repositories/goal_repository.dart';

class DeleteGoalUseCase {
  const DeleteGoalUseCase(this._repository);

  final GoalRepository _repository;

  Future<void> call(String goalId) async {
    final goals = await _repository.getGoals();
    await _repository.saveGoals(goals.where((g) => g.id != goalId).toList());
  }
}
