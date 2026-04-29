import '../entities/message_entity.dart';

abstract interface class ChatRepository {
  Future<List<ConversationEntity>> getConversations();

  Future<List<MessageEntity>> getMessages(String conversationId, {int page = 1});

  Future<MessageEntity> sendMessage({
    required String conversationId,
    required String text,
    String? mediaPath,
  });

  Future<ConversationEntity> createConversation(String participantId);
}
