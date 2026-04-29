import '../../domain/entities/enums/notification_type.dart';
import '../../domain/entities/notification_entity.dart';

class NotificationModel extends NotificationEntity {
  const NotificationModel({
    required super.id,
    required super.type,
    required super.actorId,
    required super.actorName,
    super.actorAvatarUrl,
    super.targetId,
    required super.message,
    super.isRead,
    required super.createdAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      NotificationModel(
        id:             json['id'] as String,
        type:           NotificationType.values.firstWhere(
                            (t) => t.name == json['type'],
                            orElse: () => NotificationType.system),
        actorId:        json['actor_id'] as String,
        actorName:      json['actor_name'] as String,
        actorAvatarUrl: json['actor_avatar_url'] as String?,
        targetId:       json['target_id'] as String?,
        message:        json['message'] as String,
        isRead:         json['is_read'] as bool? ?? false,
        createdAt:      DateTime.parse(json['created_at'] as String),
      );
}
