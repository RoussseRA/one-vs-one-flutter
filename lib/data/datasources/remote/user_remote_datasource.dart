import 'package:dio/dio.dart';
import '../../../core/errors/exceptions.dart';
import '../../models/user_model.dart';

abstract interface class UserRemoteDataSource {
  Future<UserModel> getUser(String userId);
  Future<UserModel> updateProfile({String? name, String? bio, String? position, String? team, String? location, List<String>? skills, String? avatarPath});
  Future<void> followUser(String userId);
  Future<void> unfollowUser(String userId);
  Future<List<UserModel>> searchUsers(String query, {int page = 1});
  Future<List<UserModel>> getFollowers(String userId, {int page = 1});
  Future<List<UserModel>> getFollowing(String userId, {int page = 1});
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final Dio _dio;
  const UserRemoteDataSourceImpl(this._dio);

  AppException _mapError(DioException e) =>
      e.error as AppException? ?? ServerException(e.message ?? '');

  @override
  Future<UserModel> getUser(String userId) async {
    try {
      final res = await _dio.get('/users/$userId');
      return UserModel.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) { throw _mapError(e); }
  }

  @override
  Future<UserModel> updateProfile({String? name, String? bio, String? position, String? team, String? location, List<String>? skills, String? avatarPath}) async {
    try {
      FormData? formData;
      if (avatarPath != null) {
        formData = FormData.fromMap({
          if (name != null) 'name': name,
          if (bio != null) 'bio': bio,
          if (position != null) 'position': position,
          if (team != null) 'team': team,
          if (location != null) 'location': location,
          if (skills != null) 'skills': skills,
          'avatar': await MultipartFile.fromFile(avatarPath),
        });
      }
      final res = await _dio.patch('/users/me', data: formData ?? {
        if (name != null) 'name': name,
        if (bio != null) 'bio': bio,
        if (position != null) 'position': position,
        if (team != null) 'team': team,
        if (location != null) 'location': location,
        if (skills != null) 'skills': skills,
      });
      return UserModel.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) { throw _mapError(e); }
  }

  @override
  Future<void> followUser(String userId) async {
    try { await _dio.post('/users/$userId/follow'); }
    on DioException catch (e) { throw _mapError(e); }
  }

  @override
  Future<void> unfollowUser(String userId) async {
    try { await _dio.delete('/users/$userId/follow'); }
    on DioException catch (e) { throw _mapError(e); }
  }

  @override
  Future<List<UserModel>> searchUsers(String query, {int page = 1}) async {
    try {
      final res = await _dio.get('/users/search', queryParameters: {'q': query, 'page': page});
      final list = res.data['data'] as List<dynamic>;
      return list.map((j) => UserModel.fromJson(j as Map<String, dynamic>)).toList();
    } on DioException catch (e) { throw _mapError(e); }
  }

  @override
  Future<List<UserModel>> getFollowers(String userId, {int page = 1}) async {
    try {
      final res = await _dio.get('/users/$userId/followers', queryParameters: {'page': page});
      final list = res.data['data'] as List<dynamic>;
      return list.map((j) => UserModel.fromJson(j as Map<String, dynamic>)).toList();
    } on DioException catch (e) { throw _mapError(e); }
  }

  @override
  Future<List<UserModel>> getFollowing(String userId, {int page = 1}) async {
    try {
      final res = await _dio.get('/users/$userId/following', queryParameters: {'page': page});
      final list = res.data['data'] as List<dynamic>;
      return list.map((j) => UserModel.fromJson(j as Map<String, dynamic>)).toList();
    } on DioException catch (e) { throw _mapError(e); }
  }
}
