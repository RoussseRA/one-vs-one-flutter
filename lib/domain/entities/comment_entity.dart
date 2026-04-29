import 'package:equatable/equatable.dart';
import 'user_entity.dart';

class CommentEntity extends Equatable {
  final String id;
  final String postId;
  final UserEntity author;
  final String text;
  final int likesCount;
  final bool isLiked;
  final DateTime createdAt;

  const CommentEntity({
    required this.id,
    required this.postId,
    required this.author,
    required this.text,
    this.likesCount = 0,
    this.isLiked = false,
    required this.createdAt,
  });

  @override
  List<Object?> get props =>
      [id, postId, author, text, likesCount, isLiked, createdAt];
}
