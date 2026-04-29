import 'package:equatable/equatable.dart';
import 'enums/post_type.dart';
import 'user_entity.dart';

/// Represents a single post in the feed.
class PostEntity extends Equatable {
  final String id;
  final UserEntity author;
  final PostType type;
  final String? caption;
  final String? mediaUrl;    // image or video URL
  final String? thumbnailUrl;
  final int likesCount;
  final int commentsCount;
  final bool isLiked;
  final bool isSaved;
  final DateTime createdAt;

  const PostEntity({
    required this.id,
    required this.author,
    required this.type,
    this.caption,
    this.mediaUrl,
    this.thumbnailUrl,
    this.likesCount = 0,
    this.commentsCount = 0,
    this.isLiked = false,
    this.isSaved = false,
    required this.createdAt,
  });

  PostEntity copyWith({
    bool? isLiked,
    bool? isSaved,
    int? likesCount,
    int? commentsCount,
  }) =>
      PostEntity(
        id: id,
        author: author,
        type: type,
        caption: caption,
        mediaUrl: mediaUrl,
        thumbnailUrl: thumbnailUrl,
        likesCount: likesCount ?? this.likesCount,
        commentsCount: commentsCount ?? this.commentsCount,
        isLiked: isLiked ?? this.isLiked,
        isSaved: isSaved ?? this.isSaved,
        createdAt: createdAt,
      );

  @override
  List<Object?> get props => [
        id, author, type, caption, mediaUrl, thumbnailUrl,
        likesCount, commentsCount, isLiked, isSaved, createdAt,
      ];
}
