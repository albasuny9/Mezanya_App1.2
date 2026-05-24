import 'package:equatable/equatable.dart';

class AppNotificationEntity extends Equatable {
  const AppNotificationEntity({
    required this.id,
    required this.type,
    required this.recurringId,
    required this.scheduledFor,
    this.isDismissed = false,
    this.isActedUpon = false,
  });

  final String id;
  final String type;
  final String recurringId;
  final DateTime scheduledFor;
  final bool isDismissed;
  final bool isActedUpon;

  AppNotificationEntity copyWith({
    String? id,
    String? type,
    String? recurringId,
    DateTime? scheduledFor,
    bool? isDismissed,
    bool? isActedUpon,
  }) {
    return AppNotificationEntity(
      id: id ?? this.id,
      type: type ?? this.type,
      recurringId: recurringId ?? this.recurringId,
      scheduledFor: scheduledFor ?? this.scheduledFor,
      isDismissed: isDismissed ?? this.isDismissed,
      isActedUpon: isActedUpon ?? this.isActedUpon,
    );
  }

  @override
  List<Object?> get props => [
        id,
        type,
        recurringId,
        scheduledFor,
        isDismissed,
        isActedUpon,
      ];
}
