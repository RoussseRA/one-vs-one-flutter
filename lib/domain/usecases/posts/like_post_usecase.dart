import '../../entities/post_entity.dart';
import '../../repositories/post_repository.dart';

class LikePostUseCase {
  final PostRepository _repository;
  const LikePostUseCase(this._repository);

  Future<PostEntity> call(String postId, {required bool currentlyLiked}) =>
      currentlyLiked
          ? _repository.unlikePost(postId)
          : _repository.likePost(postId);
}
