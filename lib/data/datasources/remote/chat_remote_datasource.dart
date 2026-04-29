import 'package:dio/dio.dart';
import '../../../core/errors/exceptions.dart';
import '../../models/message_model.dart';

abstract interface class ChatRemoteDataSource {
  Future<List<ConversationModel>> getConversations();
  Future<List<MessageModel>> getMessages(String conversationId, {int page = 1});
  Future<MessageModel> sendMessage({required String conversationId, required String text, String? mediaPath});
  Future<ConversationModel> createConversation(String participantId);
}

class ChatRemoteDataSourceImpl implements ChatRemoteDataSource {
  final Dio _dio;
  const ChatRemoteDataSourceImpl(this._dio);

  AppException _mapError(DioException e) =>
      e.error as AppException? ?? ServerException(e.message ?? '');

  @override
  Future<List<ConversationModel>> getConversations() async {
    try {
      final res = await _dio.get('/conversations');
      final list = res.data['data'] as List<dynamic>;
      return list.map((j) => ConversationModel.fromJson(j as Map<String, dynamic>)).toList();
    } on DioException catch (e) { throw _mapError(e); }
  }

  @override
  Future<List<MessageModel>> getMessages(String conversationId, {int page = 1}) async {
    try {
      final res = await _dio.get('/conversations/$conversationId/messages', queryParameters: {'page': page});
      final list = res.data['data'] as List<dynamic>;
      return list.map((j) => MessageModel.fromJson(j as Map<String, dynamic>)).toList();
    } on DioException catch (e) { throw _mapError(e); }
  }

  @override
  Future<MessageModel> sendMessage({required String conversationId, required String text, String? mediaPath}) async {
    try {
      final res = await _dio.post('/conversations/$conversationId/messages', data: {'text': text});
      return MessageModel.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) { throw _mapError(e); }
  }

  @override
  Future<ConversationModel> createConversation(String participantId) async {
    try {
      final res = await _dio.post('/conversations', data: {'participant_id': participantId});
      return ConversationModel.fromJson(res.data as Map<String, dynamic>);
    } on DioException catch (e) { throw _mapError(e); }
  }
}
