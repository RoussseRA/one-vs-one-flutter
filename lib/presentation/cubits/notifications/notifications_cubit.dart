import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/repositories/notification_repository.dart';
import '../../view_status.dart';
import 'notifications_state.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  final NotificationRepository _repo;
  NotificationsCubit({required NotificationRepository notificationRepository})
      : _repo = notificationRepository, super(NotificationsState.initial());

  Future<void> loadNotifications() async {
    emit(state.copyWith(status: ViewStatus.loading));
    try {
      final [notifs, unread] = await Future.wait([
        _repo.getNotifications(),
        _repo.getUnreadCount(),
      ]);
      emit(state.copyWith(
        status: ViewStatus.loaded,
        data: notifs as dynamic,
        unreadCount: unread as int,
      ));
    } catch (e) {
      emit(state.copyWith(status: ViewStatus.error, errorMessage: e.toString()));
    }
  }

  Future<void> markAsRead(String id) async {
    try {
      await _repo.markAsRead(id);
      final updated = (state.data ?? [])
          .map((n) => n.id == id ? n.copyWith(isRead: true) : n)
          .toList();
      emit(state.copyWith(data: updated, unreadCount: (state.unreadCount - 1).clamp(0, 9999)));
    } catch (_) {}
  }

  Future<void> markAllAsRead() async {
    try {
      await _repo.markAllAsRead();
      await loadNotifications();
    } catch (_) {}
  }
}
