import 'package:dio/dio.dart';
import '../../../core/errors/exceptions.dart';
import '../../models/comment_model.dart';
import '../../models/post_model.dart';

abstract interface class PostRemoteDataSource {
  Future<List<PostModel>> getFeed({int page = 1, int pageSize = 20});
  Future<PostModel> getPost(String postId);
  Future<PostModel> createPost({required String? caption, required String? mediaPath, required String type});
  Future<void> updatePost(String postId, {String? caption});
  Future<void> deletePost(String postId);
  Future<PostModel> likePost(String postId);
  Future<PostModel> unlikePost(String postId);
  Future<List<CommentModel>> getComments(String postId, {int page = 1});
  Future<CommentModel> addComment(String postId, String text);
  Future<void> deleteComment(String commentId);
}

class PostRemoteDataSourceImpl implements PostRemoteDataSource {
  final Dio _dio;
  const PostRemoteDataSourceImpl(this._dio);

  AppException _mapError(DioException e) =>
      e.error as AppException? ?? ServerException(e.message ?? '');

  @override
  Future<List<PostModel>> getFeed({int page = 1, int pageSize = 20}) async {
    try {
      final res = await _dio.get('/feed', queryParameters: {'page': page, 'per_page': pageSize});
      final list = res.data['data'] as List<dynamic>;
      return list.map((j) => PostModel.fromJson(j as Map<String, dynamic>)).toList();
    } on DioException catch (e) { throw _mapError(e); }
  }

  @override
  Future<PostModel> getPost(String postId) async {
    try {
      final res = await _dio.get('/posts/$postId');
      return PostModel.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) { throw _mapError(e); }
  }

  @override
  Future<PostModel> createPost({required String? caption, required String? mediaPath, required String type}) async {
    try {
      FormData? formData;
      if (mediaPath != null) {
        formData = FormData.fromMap({
          'caption': caption,
          'type': type,
          'media': await MultipartFile.fromFile(mediaPath),
        });
      }
      final res = await _dio.post('/posts', data: formData ?? {'caption': caption, 'type': type});
      return PostModel.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) { throw _mapError(e); }
  }

  @override
  Future<void> updatePost(String postId, {String? caption}) async {
    try { await _dio.patch('/posts/$postId', data: {'caption': caption}); }
    on DioException catch (e) { throw _mapError(e); }
  }

  @override
  Future<void> deletePost(String postId) async {
    try { await _dio.delete('/posts/$postId'); }
    on DioException catch (e) { throw _mapError(e); }
  }

  @override
  Future<PostModel> likePost(String postId) async {
    try {
      final res = await _dio.post('/posts/$postId/like');
      return PostModel.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) { throw _mapError(e); }
  }

  @override
  Future<PostModel> unlikePost(String postId) async {
    try {
      final res = await _dio.delete('/posts/$postId/like');
      return PostModel.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) { throw _mapError(e); }
  }

  @override
  Future<List<CommentModel>> getComments(String postId, {int page = 1}) async {
    try {
      final res = await _dio.get('/posts/$postId/comments', queryParameters: {'page': page});
      final list = res.data['data'] as List<dynamic>;
      return list.map((j) => CommentModel.fromJson(j as Map<String, dynamic>)).toList();
    } on DioException catch (e) { throw _mapError(e); }
  }

  @override
  Future<CommentModel> addComment(String postId, String text) async {
    try {
      final res = await _dio.post('/posts/$postId/comments', data: {'text': text});
      return CommentModel.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) { throw _mapError(e); }
  }

  @override
  Future<void> deleteComment(String commentId) async {
    try { await _dio.delete('/comments/$commentId'); }
    on DioException catch (e) { throw _mapError(e); }
  }
}
