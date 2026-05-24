import 'package:mezanya/features/goals/data/data_sources/abstract/goal_local_data_source.dart';
import 'package:mezanya/features/goals/domain/entities/goal_entity.dart';
import 'package:mezanya/features/goals/domain/repositories/goal_repository.dart';

class GoalRepositoryImpl implements GoalRepository {
  GoalRepositoryImpl(this._dataSource);

  final GoalLocalDataSource _dataSource;

  @override
  Future<List<GoalEntity>> getGoals() {
    return _dataSource.getGoals();
  }

  @override
  Future<void> saveGoals(List<GoalEntity> goals) {
    return _dataSource.saveGoals(goals);
  }
}
