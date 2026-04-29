import 'package:dio/dio.dart';
import '../../../core/errors/exceptions.dart';
import '../../models/notification_model.dart';

abstract interface class NotificationRemoteDataSource {
  Future<List<NotificationModel>> getNotifications({int page = 1});
  Future<void> markAsRead(String notificationId);
  Future<void> markAllAsRead();
  Future<int> getUnreadCount();
}

class NotificationRemoteDataSourceImpl implements NotificationRemoteDataSource {
  final Dio _dio;
  const NotificationRemoteDataSourceImpl(this._dio);

  AppException _mapError(DioException e) =>
      e.error as AppException? ?? ServerException(e.message ?? '');

  @override
  Future<List<NotificationModel>> getNotifications({int page = 1}) async {
    try {
      final res = await _dio.get('/notifications', queryParameters: {'page': page});
      final list = res.data['data'] as List<dynamic>;
      return list.map((j) => NotificationModel.fromJson(j as Map<String, dynamic>)).toList();
    } on DioException catch (e) { throw _mapError(e); }
  }

  @override
  Future<void> markAsRead(String notificationId) async {
    try { await _dio.patch('/notifications/$notificationId/read'); }
    on DioException catch (e) { throw _mapError(e); }
  }

  @override
  Future<void> markAllAsRead() async {
    try { await _dio.patch('/notifications/read-all'); }
    on DioException catch (e) { throw _mapError(e); }
  }

  @override
  Future<int> getUnreadCount() async {
    try {
      final res = await _dio.get('/notifications/unread-count');
      return res.data['count'] as int? ?? 0;
    } on DioException catch (e) { throw _mapError(e); }
  }
}
