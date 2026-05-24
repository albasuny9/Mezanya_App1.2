import 'package:mezanya/features/notifications/data/data_sources/abstract/notification_local_data_source.dart';
import 'package:mezanya/features/notifications/domain/entities/app_notification_entity.dart';
import 'package:mezanya/features/notifications/domain/repositories/notification_repository.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  NotificationRepositoryImpl(this._dataSource);

  final NotificationLocalDataSource _dataSource;

  @override
  Future<List<AppNotificationEntity>> getNotifications() {
    return _dataSource.getNotifications();
  }

  @override
  Future<void> saveNotifications(List<AppNotificationEntity> notifications) {
    return _dataSource.saveNotifications(notifications);
  }
}
