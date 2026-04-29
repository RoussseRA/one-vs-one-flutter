import '../../domain/entities/enums/post_type.dart';
import '../../domain/entities/post_entity.dart';
import 'user_model.dart';

class PostModel extends PostEntity {
  const PostModel({
    required super.id,
    required super.author,
    required super.type,
    super.caption,
    super.mediaUrl,
    super.thumbnailUrl,
    super.likesCount,
    super.commentsCount,
    super.isLiked,
    super.isSaved,
    required super.createdAt,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) => PostModel(
        id:            json['id'] as String,
        author:        UserModel.fromJson(json['author'] as Map<String, dynamic>),
        type:          PostType.values.firstWhere(
                           (t) => t.name == json['type'],
                           orElse: () => PostType.text),
        caption:       json['caption'] as String?,
        mediaUrl:      json['media_url'] as String?,
        thumbnailUrl:  json['thumbnail_url'] as String?,
        likesCount:    json['likes_count'] as int? ?? 0,
        commentsCount: json['comments_count'] as int? ?? 0,
        isLiked:       json['is_liked'] as bool? ?? false,
        isSaved:       json['is_saved'] as bool? ?? false,
        createdAt:     DateTime.parse(json['created_at'] as String),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'author': UserModel.fromEntity(author).toJson(),
        'type': type.name,
        'caption': caption,
        'media_url': mediaUrl,
        'thumbnail_url': thumbnailUrl,
        'likes_count': likesCount,
        'comments_count': commentsCount,
        'is_liked': isLiked,
        'is_saved': isSaved,
        'created_at': createdAt.toIso8601String(),
      };
}
