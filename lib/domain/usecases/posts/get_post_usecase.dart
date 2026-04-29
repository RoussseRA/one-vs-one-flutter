import '../../entities/post_entity.dart';
import '../../repositories/post_repository.dart';

class GetPostUseCase {
  final PostRepository _repo;
  const GetPostUseCase(this._repo);
  Future<PostEntity> call(String postId) => _repo.getPost(postId);
}
