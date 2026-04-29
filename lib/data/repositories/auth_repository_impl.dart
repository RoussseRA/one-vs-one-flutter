import 'dart:convert';
import '../../../domain/entities/user_entity.dart';
import '../../../domain/repositories/auth_repository.dart';
import '../../datasources/local/local_storage_datasource.dart';
import '../../datasources/remote/auth_remote_datasource.dart';
import '../../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remote;
  final LocalStorageDataSource _local;

  const AuthRepositoryImpl(this._remote, this._local);

  @override
  Future<UserEntity> login({required String email, required String password}) async {
    final result = await _remote.login(email: email, password: password);
    await _local.saveToken(result.token);
    await _local.saveUserJson(jsonEncode(result.user.toJson()));
    return result.user;
  }

  @override
  Future<UserEntity> register({required String name, required String email, required String password}) async {
    final result = await _remote.register(name: name, email: email, password: password);
    await _local.saveToken(result.token);
    await _local.saveUserJson(jsonEncode(result.user.toJson()));
    return result.user;
  }

  @override
  Future<void> forgotPassword({required String email}) =>
      _remote.forgotPassword(email: email);

  @override
  Future<void> logout() async {
    await _remote.logout();
    await _local.clearAll();
  }

  @override
  Future<UserEntity?> getCurrentUser() async {
    final json = await _local.getUserJson();
    if (json == null) return null;
    return UserModel.fromJson(jsonDecode(json) as Map<String, dynamic>);
  }

  @override
  Future<bool> isAuthenticated() async {
    final token = await _local.getToken();
    return token != null && token.isNotEmpty;
  }
}
