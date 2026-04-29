import 'package:dio/dio.dart';
import '../../errors/exceptions.dart';

/// Maps DioException status codes to typed [AppException] subclasses.
class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        return handler.reject(
          DioException(
            requestOptions: err.requestOptions,
            error: const NetworkException(),
            type: err.type,
          ),
        );
      case DioExceptionType.badResponse:
        final code    = err.response?.statusCode;
        final message = _extractMessage(err.response);
        final ex = switch (code) {
          400 => BadRequestException(message),
          401 => UnauthorizedException(message),
          403 => ForbiddenException(message),
          404 => NotFoundException(message),
          _   => ServerException(message),
        };
        return handler.reject(
          DioException(requestOptions: err.requestOptions, error: ex, type: err.type),
        );
      default:
        handler.next(err);
    }
  }

  String _extractMessage(Response? response) {
    try {
      final data = response?.data;
      if (data is Map) {
        return (data['message'] ?? data['error'] ?? 'Error desconocido').toString();
      }
    } catch (_) {}
    return 'Error desconocido';
  }
}
