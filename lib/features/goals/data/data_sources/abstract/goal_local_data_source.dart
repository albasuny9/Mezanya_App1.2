import 'package:mezanya/features/goals/domain/entities/goal_entity.dart';

abstract class GoalLocalDataSource {
  Future<List<GoalEntity>> getGoals();

  Future<void> saveGoals(List<GoalEntity> goals);
}
