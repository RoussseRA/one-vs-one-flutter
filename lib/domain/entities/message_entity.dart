import 'package:equatable/equatable.dart';

enum MessageStatus { sent, delivered, read }

class MessageEntity extends Equatable {
  final String id;
  final String conversationId;
  final String senderId;
  final String text;
  final String? mediaUrl;
  final MessageStatus status;
  final DateTime createdAt;

  const MessageEntity({
    required this.id,
    required this.conversationId,
    required this.senderId,
    required this.text,
    this.mediaUrl,
    this.status = MessageStatus.sent,
    required this.createdAt,
  });

  @override
  List<Object?> get props =>
      [id, conversationId, senderId, text, mediaUrl, status, createdAt];
}

class ConversationEntity extends Equatable {
  final String id;
  final String participantId;
  final String participantName;
  final String? participantAvatarUrl;
  final MessageEntity? lastMessage;
  final int unreadCount;

  const ConversationEntity({
    required this.id,
    required this.participantId,
    required this.participantName,
    this.participantAvatarUrl,
    this.lastMessage,
    this.unreadCount = 0,
  });

  @override
  List<Object?> get props => [
        id, participantId, participantName,
        participantAvatarUrl, lastMessage, unreadCount,
      ];
}
