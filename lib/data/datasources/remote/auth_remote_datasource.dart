import 'package:dio/dio.dart';
import '../../../core/errors/exceptions.dart';
import '../../models/user_model.dart';

abstract interface class AuthRemoteDataSource {
  Future<({UserModel user, String token})> login({
    required String email,
    required String password,
  });

  Future<({UserModel user, String token})> register({
    required String name,
    required String email,
    required String password,
  });

  Future<void> forgotPassword({required String email});
  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio _dio;
  const AuthRemoteDataSourceImpl(this._dio);

  @override
  Future<({UserModel user, String token})> login({
    required String email,
    required String password,
  }) async {
    try {
      final res = await _dio.post('/auth/login', data: {
        'email': email,
        'password': password,
      });
      final data = res.data as Map<String, dynamic>;
      return (
        user: UserModel.fromJson(data['user'] as Map<String, dynamic>),
        token: data['token'] as String,
      );
    } on DioException catch (e) {
      throw e.error as AppException? ?? ServerException(e.message ?? '');
    }
  }

  @override
  Future<({UserModel user, String token})> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final res = await _dio.post('/auth/register', data: {
        'name': name,
        'email': email,
        'password': password,
      });
      final data = res.data as Map<String, dynamic>;
      return (
        user: UserModel.fromJson(data['user'] as Map<String, dynamic>),
        token: data['token'] as String,
      );
    } on DioException catch (e) {
      throw e.error as AppException? ?? ServerException(e.message ?? '');
    }
  }

  @override
  Future<void> forgotPassword({required String email}) async {
    try {
      await _dio.post('/auth/forgot-password', data: {'email': email});
    } on DioException catch (e) {
      throw e.error as AppException? ?? ServerException(e.message ?? '');
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _dio.post('/auth/logout');
    } on DioException catch (e) {
      throw e.error as AppException? ?? ServerException(e.message ?? '');
    }
  }
}
