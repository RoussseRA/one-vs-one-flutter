import '../../domain/entities/notification_entity.dart';
import '../../domain/repositories/notification_repository.dart';

/// Placeholder — replace with a real remote data source implementation.
class StubNotificationRepository implements NotificationRepository {
  @override Future<List<NotificationEntity>> getNotifications({int page = 1}) async => [];
  @override Future<void> markAsRead(String id) async {}
  @override Future<void> markAllAsRead() async {}
  @override Future<int> getUnreadCount() async => 0;
}
