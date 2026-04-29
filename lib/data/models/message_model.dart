import '../../domain/entities/message_entity.dart';

class MessageModel extends MessageEntity {
  const MessageModel({
    required super.id,
    required super.conversationId,
    required super.senderId,
    required super.text,
    super.mediaUrl,
    super.status,
    required super.createdAt,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) => MessageModel(
        id:             json['id'] as String,
        conversationId: json['conversation_id'] as String,
        senderId:       json['sender_id'] as String,
        text:           json['text'] as String,
        mediaUrl:       json['media_url'] as String?,
        status:         MessageStatus.values.firstWhere(
                            (s) => s.name == json['status'],
                            orElse: () => MessageStatus.sent),
        createdAt:      DateTime.parse(json['created_at'] as String),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'conversation_id': conversationId,
        'sender_id': senderId,
        'text': text,
        'media_url': mediaUrl,
        'status': status.name,
        'created_at': createdAt.toIso8601String(),
      };
}

class ConversationModel extends ConversationEntity {
  const ConversationModel({
    required super.id,
    required super.participantId,
    required super.participantName,
    super.participantAvatarUrl,
    super.lastMessage,
    super.unreadCount,
  });

  factory ConversationModel.fromJson(Map<String, dynamic> json) {
    final lastMsgJson = json['last_message'] as Map<String, dynamic>?;
    return ConversationModel(
      id:                   json['id'] as String,
      participantId:        json['participant_id'] as String,
      participantName:      json['participant_name'] as String,
      participantAvatarUrl: json['participant_avatar_url'] as String?,
      lastMessage:          lastMsgJson != null
                                ? MessageModel.fromJson(lastMsgJson)
                                : null,
      unreadCount:          json['unread_count'] as int? ?? 0,
    );
  }
}
