import 'package:mezanya/features/notifications/domain/entities/app_notification_entity.dart';
import 'package:mezanya/features/notifications/domain/repositories/notification_repository.dart';

class GetNotificationsUseCase {
  const GetNotificationsUseCase(this._repository);

  final NotificationRepository _repository;

  Future<List<AppNotificationEntity>> call() {
    return _repository.getNotifications();
  }
}
