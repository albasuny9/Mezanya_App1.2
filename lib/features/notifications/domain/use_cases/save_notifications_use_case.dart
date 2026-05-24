import 'package:mezanya/features/notifications/domain/entities/app_notification_entity.dart';
import 'package:mezanya/features/notifications/domain/repositories/notification_repository.dart';

class SaveNotificationsUseCase {
  const SaveNotificationsUseCase(this._repository);

  final NotificationRepository _repository;

  Future<void> call(List<AppNotificationEntity> notifications) {
    return _repository.saveNotifications(notifications);
  }
}
