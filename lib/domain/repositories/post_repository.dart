import '../entities/comment_entity.dart';
import '../entities/post_entity.dart';

abstract interface class PostRepository {
  Future<List<PostEntity>> getFeed({int page = 1, int pageSize = 20});

  Future<PostEntity> getPost(String postId);

  Future<PostEntity> createPost({
    required String? caption,
    required String? mediaPath,
    required String type,
  });

  Future<void> updatePost(String postId, {String? caption});

  Future<void> deletePost(String postId);

  Future<PostEntity> likePost(String postId);

  Future<PostEntity> unlikePost(String postId);

  Future<List<CommentEntity>> getComments(String postId, {int page = 1});

  Future<CommentEntity> addComment(String postId, String text);

  Future<void> deleteComment(String commentId);
}
