/// Base class for all app exceptions.
abstract class AppException implements Exception {
  final String message;
  final int? statusCode;

  const AppException(this.message, {this.statusCode});

  @override
  String toString() => '$runtimeType($statusCode): $message';
}

/// HTTP 500 — internal server error.
class ServerException extends AppException {
  const ServerException([String message = 'Error interno del servidor'])
      : super(message, statusCode: 500);
}

/// No internet connection.
class NetworkException extends AppException {
  const NetworkException([String message = 'Sin conexión a internet'])
      : super(message);
}

/// HTTP 401 — invalid or expired token.
class UnauthorizedException extends AppException {
  const UnauthorizedException([String message = 'Sesión inválida o expirada'])
      : super(message, statusCode: 401);
}

/// HTTP 404 — resource not found.
class NotFoundException extends AppException {
  const NotFoundException([String message = 'Recurso no encontrado'])
      : super(message, statusCode: 404);
}

/// HTTP 400 — bad request / validation error.
class BadRequestException extends AppException {
  const BadRequestException([String message = 'Solicitud inválida'])
      : super(message, statusCode: 400);
}

/// HTTP 403 — forbidden.
class ForbiddenException extends AppException {
  const ForbiddenException([String message = 'Acceso denegado'])
      : super(message, statusCode: 403);
}

/// Local storage read/write failure.
class CacheException extends AppException {
  const CacheException([String message = 'Error al acceder al almacenamiento local'])
      : super(message);
}
