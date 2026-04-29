import 'package:equatable/equatable.dart';

/// Domain-layer failure — maps from [AppException] after crossing
/// the repository boundary.
abstract class Failure extends Equatable {
  final String message;
  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

class ServerFailure     extends Failure { const ServerFailure(super.message); }
class NetworkFailure    extends Failure { const NetworkFailure(super.message); }
class UnauthorizedFailure extends Failure { const UnauthorizedFailure(super.message); }
class NotFoundFailure   extends Failure { const NotFoundFailure(super.message); }
class BadRequestFailure extends Failure { const BadRequestFailure(super.message); }
class CacheFailure      extends Failure { const CacheFailure(super.message); }
class UnknownFailure    extends Failure { const UnknownFailure(super.message); }
