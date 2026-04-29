import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/enums/auth_status.dart';
import '../../../domain/usecases/auth/forgot_password_usecase.dart';
import '../../../domain/usecases/auth/login_usecase.dart';
import '../../../domain/usecases/auth/logout_usecase.dart';
import '../../../domain/usecases/auth/register_usecase.dart';
import '../../../domain/repositories/auth_repository.dart';
import '../../view_status.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase _login;
  final RegisterUseCase _register;
  final LogoutUseCase _logout;
  final ForgotPasswordUseCase _forgotPassword;
  final AuthRepository _authRepository;

  AuthCubit({
    required LoginUseCase login,
    required RegisterUseCase register,
    required LogoutUseCase logout,
    required ForgotPasswordUseCase forgotPassword,
    required AuthRepository authRepository,
  })  : _login = login,
        _register = register,
        _logout = logout,
        _forgotPassword = forgotPassword,
        _authRepository = authRepository,
        super(AuthState.initial());

  /// Called on app start to restore session.
  Future<void> checkSession() async {
    emit(state.copyWith(status: ViewStatus.loading));
    try {
      final isAuth = await _authRepository.isAuthenticated();
      if (isAuth) {
        final user = await _authRepository.getCurrentUser();
        emit(state.copyWith(
          status: ViewStatus.loaded,
          data: user,
          authStatus: AuthStatus.authenticated,
        ));
      } else {
        emit(state.copyWith(
          status: ViewStatus.loaded,
          authStatus: AuthStatus.unauthenticated,
        ));
      }
    } catch (e) {
      emit(state.copyWith(
        status: ViewStatus.loaded,
        authStatus: AuthStatus.unauthenticated,
      ));
    }
  }

  Future<void> login({required String email, required String password}) async {
    emit(state.copyWith(status: ViewStatus.loading));
    try {
      final user = await _login(email: email, password: password);
      emit(state.copyWith(
        status: ViewStatus.loaded,
        data: user,
        authStatus: AuthStatus.authenticated,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: ViewStatus.error,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> register({required String name, required String email, required String password}) async {
    emit(state.copyWith(status: ViewStatus.loading));
    try {
      final user = await _register(name: name, email: email, password: password);
      emit(state.copyWith(
        status: ViewStatus.loaded,
        data: user,
        authStatus: AuthStatus.authenticated,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: ViewStatus.error,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> forgotPassword({required String email}) async {
    emit(state.copyWith(status: ViewStatus.loading));
    try {
      await _forgotPassword(email: email);
      emit(state.copyWith(status: ViewStatus.loaded));
    } catch (e) {
      emit(state.copyWith(status: ViewStatus.error, errorMessage: e.toString()));
    }
  }

  Future<void> logout() async {
    try {
      await _logout();
    } catch (_) {}
    emit(AuthState.initial().copyWith(authStatus: AuthStatus.unauthenticated));
  }
}
