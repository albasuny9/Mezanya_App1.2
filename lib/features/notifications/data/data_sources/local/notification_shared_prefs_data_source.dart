import 'dart:convert';

import 'package:mezanya/core/constants/storage_keys.dart';
import 'package:mezanya/features/notifications/data/data_sources/abstract/notification_local_data_source.dart';
import 'package:mezanya/features/notifications/data/models/app_notification_model.dart';
import 'package:mezanya/features/notifications/domain/entities/app_notification_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotificationSharedPrefsDataSource implements NotificationLocalDataSource {
  NotificationSharedPrefsDataSource(this._prefs);

  final SharedPreferences _prefs;

  @override
  Future<List<AppNotificationEntity>> getNotifications() async {
    final raw = _prefs.getString(StorageKeys.notifications);
    if (raw == null || raw.isEmpty) return [];

    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map(
          (item) =>
              AppNotificationModel.fromJson(item as Map<String, dynamic>),
        )
        .toList();
  }

  @override
  Future<void> saveNotifications(
    List<AppNotificationEntity> notifications,
  ) async {
    final encoded = jsonEncode(
      notifications
          .map((n) => AppNotificationModel.fromEntity(n).toJson())
          .toList(),
    );
    await _prefs.setString(StorageKeys.notifications, encoded);
  }
}
