import '../../../domain/entities/enums/auth_status.dart';
import '../../../domain/entities/user_entity.dart';
import '../../view_status.dart';

class AuthState extends ViewState<UserEntity> {
  final AuthStatus authStatus;

  const AuthState({
    required super.status,
    super.data,
    super.errorMessage,
    this.authStatus = AuthStatus.unknown,
  });

  factory AuthState.initial() => const AuthState(
        status: ViewStatus.initial,
        authStatus: AuthStatus.unknown,
      );

  @override
  AuthState copyWith({
    ViewStatus? status,
    UserEntity? data,
    String? errorMessage,
    AuthStatus? authStatus,
  }) =>
      AuthState(
        status:      status      ?? this.status,
        data:        data        ?? this.data,
        errorMessage: errorMessage ?? this.errorMessage,
        authStatus:  authStatus  ?? this.authStatus,
      );

  @override
  List<Object?> get props => [...super.props, authStatus];
}
