import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mezanya/features/notifications/domain/entities/app_notification_entity.dart';
import 'package:mezanya/features/notifications/domain/use_cases/get_notifications_use_case.dart';
import 'package:mezanya/features/notifications/domain/use_cases/save_notifications_use_case.dart';
import 'package:mezanya/features/notifications/presentation/cubits/notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  NotificationCubit({
    required GetNotificationsUseCase getNotificationsUseCase,
    required SaveNotificationsUseCase saveNotificationsUseCase,
  })  : _getNotificationsUseCase = getNotificationsUseCase,
        _saveNotificationsUseCase = saveNotificationsUseCase,
        super(const NotificationInitial());

  final GetNotificationsUseCase _getNotificationsUseCase;
  final SaveNotificationsUseCase _saveNotificationsUseCase;

  Future<void> loadNotifications() async {
    emit(const NotificationLoading());
    try {
      final notifications = await _getNotificationsUseCase();
      emit(NotificationLoaded(notifications));
    } catch (e) {
      emit(NotificationError(e.toString()));
    }
  }

  Future<void> saveAll(List<AppNotificationEntity> notifications) async {
    try {
      await _saveNotificationsUseCase(notifications);
      await loadNotifications();
    } catch (e) {
      emit(NotificationError(e.toString()));
    }
  }

  Future<void> dismiss(String notificationId) async {
    final current = state;
    if (current is! NotificationLoaded) return;
    final updated = current.notifications
        .map(
          (n) => n.id == notificationId
              ? n.copyWith(isDismissed: true)
              : n,
        )
        .toList();
    await saveAll(updated);
  }
}
