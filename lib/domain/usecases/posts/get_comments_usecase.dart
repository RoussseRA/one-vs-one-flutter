import '../../entities/comment_entity.dart';
import '../../repositories/post_repository.dart';

class GetCommentsUseCase {
  final PostRepository _repo;
  const GetCommentsUseCase(this._repo);
  Future<List<CommentEntity>> call(String postId, {int page = 1}) =>
      _repo.getComments(postId, page: page);
}
