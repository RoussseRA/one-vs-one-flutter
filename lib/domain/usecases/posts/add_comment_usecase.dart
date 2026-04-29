import '../../entities/comment_entity.dart';
import '../../repositories/post_repository.dart';

class AddCommentUseCase {
  final PostRepository _repo;
  const AddCommentUseCase(this._repo);
  Future<CommentEntity> call(String postId, String text) =>
      _repo.addComment(postId, text);
}
