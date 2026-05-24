import 'package:mezanya/features/notifications/domain/entities/app_notification_entity.dart';

abstract class NotificationRepository {
  Future<List<AppNotificationEntity>> getNotifications();

  Future<void> saveNotifications(List<AppNotificationEntity> notifications);
}
