import 'package:mezanya/features/goals/domain/entities/goal_entity.dart';
import 'package:mezanya/features/goals/domain/repositories/goal_repository.dart';

class GetGoalsUseCase {
  const GetGoalsUseCase(this._repository);

  final GoalRepository _repository;

  Future<List<GoalEntity>> call() => _repository.getGoals();
}
