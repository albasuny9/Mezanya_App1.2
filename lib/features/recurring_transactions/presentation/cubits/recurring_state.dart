import 'package:equatable/equatable.dart';
import 'package:mezanya/features/recurring_transactions/domain/entities/recurring_transaction_entity.dart';

abstract class RecurringState extends Equatable {
  const RecurringState();

  @override
  List<Object?> get props => [];
}

class RecurringInitial extends RecurringState {
  const RecurringInitial();
}

class RecurringLoading extends RecurringState {
  const RecurringLoading();
}

class RecurringLoaded extends RecurringState {
  const RecurringLoaded(this.items);

  final List<RecurringTransactionEntity> items;

  @override
  List<Object?> get props => [items];
}

class RecurringError extends RecurringState {
  const RecurringError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
