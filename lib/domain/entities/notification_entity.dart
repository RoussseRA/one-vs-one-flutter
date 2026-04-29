import 'package:equatable/equatable.dart';
import 'enums/notification_type.dart';

class NotificationEntity extends Equatable {
  final String id;
  final NotificationType type;
  final String actorId;
  final String actorName;
  final String? actorAvatarUrl;
  final String? targetId;    // post id, conversation id, etc.
  final String message;
  final bool isRead;
  final DateTime createdAt;

  const NotificationEntity({
    required this.id,
    required this.type,
    required this.actorId,
    required this.actorName,
    this.actorAvatarUrl,
    this.targetId,
    required this.message,
    this.isRead = false,
    required this.createdAt,
  });

  NotificationEntity copyWith({
    String? id,
    NotificationType? type,
    String? actorId,
    String? actorName,
    String? actorAvatarUrl,
    String? targetId,
    String? message,
    bool? isRead,
    DateTime? createdAt,
  }) => NotificationEntity(
    id:             id             ?? this.id,
    type:           type           ?? this.type,
    actorId:        actorId        ?? this.actorId,
    actorName:      actorName      ?? this.actorName,
    actorAvatarUrl: actorAvatarUrl ?? this.actorAvatarUrl,
    targetId:       targetId       ?? this.targetId,
    message:        message        ?? this.message,
    isRead:         isRead         ?? this.isRead,
    createdAt:      createdAt      ?? this.createdAt,
  );

  @override
  List<Object?> get props => [
        id, type, actorId, actorName, actorAvatarUrl,
        targetId, message, isRead, createdAt,
      ];
}
