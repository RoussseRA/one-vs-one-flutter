import '../entities/user_entity.dart';

/// Contract for authentication operations.
abstract interface class AuthRepository {
  /// Returns authenticated [UserEntity] or throws [AppException].
  Future<UserEntity> login({required String email, required String password});

  Future<UserEntity> register({
    required String name,
    required String email,
    required String password,
  });

  Future<void> forgotPassword({required String email});

  Future<void> logout();

  /// Returns the locally persisted user, or null if none.
  Future<UserEntity?> getCurrentUser();

  /// Whether a valid token is stored locally.
  Future<bool> isAuthenticated();
}
