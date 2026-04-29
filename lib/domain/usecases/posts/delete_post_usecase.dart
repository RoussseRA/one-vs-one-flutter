import '../../repositories/post_repository.dart';

class DeletePostUseCase {
  final PostRepository _repository;
  const DeletePostUseCase(this._repository);

  Future<void> call(String postId) => _repository.deletePost(postId);
}
