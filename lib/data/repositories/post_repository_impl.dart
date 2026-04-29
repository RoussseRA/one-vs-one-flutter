import '../../../domain/entities/comment_entity.dart';
import '../../../domain/entities/post_entity.dart';
import '../../../domain/repositories/post_repository.dart';
import '../../datasources/remote/post_remote_datasource.dart';

class PostRepositoryImpl implements PostRepository {
  final PostRemoteDataSource _remote;
  const PostRepositoryImpl(this._remote);

  @override Future<List<PostEntity>> getFeed({int page = 1, int pageSize = 20}) => _remote.getFeed(page: page, pageSize: pageSize);
  @override Future<PostEntity> getPost(String postId) => _remote.getPost(postId);
  @override Future<PostEntity> createPost({required String? caption, required String? mediaPath, required String type}) => _remote.createPost(caption: caption, mediaPath: mediaPath, type: type);
  @override Future<void> updatePost(String postId, {String? caption}) => _remote.updatePost(postId, caption: caption);
  @override Future<void> deletePost(String postId) => _remote.deletePost(postId);
  @override Future<PostEntity> likePost(String postId) => _remote.likePost(postId);
  @override Future<PostEntity> unlikePost(String postId) => _remote.unlikePost(postId);
  @override Future<List<CommentEntity>> getComments(String postId, {int page = 1}) => _remote.getComments(postId, page: page);
  @override Future<CommentEntity> addComment(String postId, String text) => _remote.addComment(postId, text);
  @override Future<void> deleteComment(String commentId) => _remote.deleteComment(commentId);
}
