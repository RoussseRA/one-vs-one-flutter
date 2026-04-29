import '../../domain/entities/comment_entity.dart';
import 'user_model.dart';

class CommentModel extends CommentEntity {
  const CommentModel({
    required super.id,
    required super.postId,
    required super.author,
    required super.text,
    super.likesCount,
    super.isLiked,
    required super.createdAt,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) => CommentModel(
        id:         json['id'] as String,
        postId:     json['post_id'] as String,
        author:     UserModel.fromJson(json['author'] as Map<String, dynamic>),
        text:       json['text'] as String,
        likesCount: json['likes_count'] as int? ?? 0,
        isLiked:    json['is_liked'] as bool? ?? false,
        createdAt:  DateTime.parse(json['created_at'] as String),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'post_id': postId,
        'author': UserModel.fromEntity(author).toJson(),
        'text': text,
        'likes_count': likesCount,
        'is_liked': isLiked,
        'created_at': createdAt.toIso8601String(),
      };
}
