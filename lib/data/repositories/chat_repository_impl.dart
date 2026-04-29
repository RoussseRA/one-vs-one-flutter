import '../../../domain/entities/message_entity.dart';
import '../../../domain/repositories/chat_repository.dart';
import '../../datasources/remote/chat_remote_datasource.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDataSource _remote;
  const ChatRepositoryImpl(this._remote);

  @override Future<List<ConversationEntity>> getConversations() => _remote.getConversations();
  @override Future<List<MessageEntity>> getMessages(String conversationId, {int page = 1}) => _remote.getMessages(conversationId, page: page);
  @override Future<MessageEntity> sendMessage({required String conversationId, required String text, String? mediaPath}) => _remote.sendMessage(conversationId: conversationId, text: text, mediaPath: mediaPath);
  @override Future<ConversationEntity> createConversation(String participantId) => _remote.createConversation(participantId);
}
