import 'package:equatable/equatable.dart';
import 'package:mezanya/features/goals/domain/entities/goal_entity.dart';

abstract class GoalState extends Equatable {
  const GoalState();

  @override
  List<Object?> get props => [];
}

class GoalInitial extends GoalState {
  const GoalInitial();
}

class GoalLoading extends GoalState {
  const GoalLoading();
}

class GoalLoaded extends GoalState {
  const GoalLoaded(this.goals);

  final List<GoalEntity> goals;

  @override
  List<Object?> get props => [goals];
}

class GoalError extends GoalState {
  const GoalError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
