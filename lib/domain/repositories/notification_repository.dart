import '../entities/notification_entity.dart';

abstract interface class NotificationRepository {
  Future<List<NotificationEntity>> getNotifications({int page = 1});

  Future<void> markAsRead(String notificationId);

  Future<void> markAllAsRead();

  Future<int> getUnreadCount();
}
