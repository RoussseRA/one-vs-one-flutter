import '../../../domain/entities/notification_entity.dart';
import '../../view_status.dart';

class NotificationsState extends ViewState<List<NotificationEntity>> {
  final int unreadCount;
  const NotificationsState({required super.status, super.data, super.errorMessage, this.unreadCount = 0});
  factory NotificationsState.initial() => const NotificationsState(status: ViewStatus.initial);
  @override NotificationsState copyWith({ViewStatus? status, List<NotificationEntity>? data, String? errorMessage, int? unreadCount}) =>
      NotificationsState(status: status ?? this.status, data: data ?? this.data, errorMessage: errorMessage ?? this.errorMessage, unreadCount: unreadCount ?? this.unreadCount);
  @override List<Object?> get props => [...super.props, unreadCount];
}
