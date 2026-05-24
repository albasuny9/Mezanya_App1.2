import 'package:equatable/equatable.dart';
import 'package:mezanya/features/lent/domain/entities/lent_entry_entity.dart';

class LentRecordEntity extends Equatable {
  const LentRecordEntity({
    required this.id,
    required this.personName,
    required this.direction,
    required this.walletId,
    required this.createdAt,
    this.isSettled = false,
    this.entries = const [],
  });

  final String id;
  final String personName;
  final String direction;
  final String walletId;
  final DateTime createdAt;
  final bool isSettled;
  final List<LentEntryEntity> entries;

  double get outstandingAmount => entries
      .where((e) => !e.isSettled)
      .fold(0.0, (sum, e) => sum + e.amount);

  LentRecordEntity copyWith({
    String? id,
    String? personName,
    String? direction,
    String? walletId,
    DateTime? createdAt,
    bool? isSettled,
    List<LentEntryEntity>? entries,
  }) {
    return LentRecordEntity(
      id: id ?? this.id,
      personName: personName ?? this.personName,
      direction: direction ?? this.direction,
      walletId: walletId ?? this.walletId,
      createdAt: createdAt ?? this.createdAt,
      isSettled: isSettled ?? this.isSettled,
      entries: entries ?? this.entries,
    );
  }

  @override
  List<Object?> get props => [
        id,
        personName,
        direction,
        walletId,
        createdAt,
        isSettled,
        entries,
      ];
}
