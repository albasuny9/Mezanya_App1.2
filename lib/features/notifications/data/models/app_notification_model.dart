import 'package:mezanya/features/notifications/domain/entities/app_notification_entity.dart';

class AppNotificationModel extends AppNotificationEntity {
  const AppNotificationModel({
    required super.id,
    required super.type,
    required super.recurringId,
    required super.scheduledFor,
    super.isDismissed,
    super.isActedUpon,
  });

  factory AppNotificationModel.fromJson(Map<String, dynamic> json) {
    return AppNotificationModel(
      id: json['id'] as String,
      type: json['type'] as String,
      recurringId: json['recurringId'] as String,
      scheduledFor: DateTime.parse(json['scheduledFor'] as String),
      isDismissed: json['isDismissed'] as bool? ?? false,
      isActedUpon: json['isActedUpon'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type,
        'recurringId': recurringId,
        'scheduledFor': scheduledFor.toIso8601String(),
        'isDismissed': isDismissed,
        'isActedUpon': isActedUpon,
      };

  factory AppNotificationModel.fromEntity(AppNotificationEntity entity) {
    return AppNotificationModel(
      id: entity.id,
      type: entity.type,
      recurringId: entity.recurringId,
      scheduledFor: entity.scheduledFor,
      isDismissed: entity.isDismissed,
      isActedUpon: entity.isActedUpon,
    );
  }

  AppNotificationEntity toEntity() => AppNotificationEntity(
        id: id,
        type: type,
        recurringId: recurringId,
        scheduledFor: scheduledFor,
        isDismissed: isDismissed,
        isActedUpon: isActedUpon,
      );
}
