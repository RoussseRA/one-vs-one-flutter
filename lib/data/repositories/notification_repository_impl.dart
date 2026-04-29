import '../../domain/entities/notification_entity.dart';
import '../../domain/repositories/notification_repository.dart';
import '../datasources/remote/notification_remote_datasource.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationRemoteDataSource _remote;
  const NotificationRepositoryImpl(this._remote);

  @override Future<List<NotificationEntity>> getNotifications({int page = 1}) =>
      _remote.getNotifications(page: page);

  @override Future<void> markAsRead(String notificationId) =>
      _remote.markAsRead(notificationId);

  @override Future<void> markAllAsRead() => _remote.markAllAsRead();

  @override Future<int> getUnreadCount() => _remote.getUnreadCount();
}
