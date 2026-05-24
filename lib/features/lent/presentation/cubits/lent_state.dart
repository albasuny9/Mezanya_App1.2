import 'package:equatable/equatable.dart';
import 'package:mezanya/features/lent/domain/entities/lent_record_entity.dart';

abstract class LentState extends Equatable {
  const LentState();

  @override
  List<Object?> get props => [];
}

class LentInitial extends LentState {
  const LentInitial();
}

class LentLoading extends LentState {
  const LentLoading();
}

class LentLoaded extends LentState {
  const LentLoaded(this.records);

  final List<LentRecordEntity> records;

  @override
  List<Object?> get props => [records];
}

class LentError extends LentState {
  const LentError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
