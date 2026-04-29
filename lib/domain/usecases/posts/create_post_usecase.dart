import '../../entities/post_entity.dart';
import '../../repositories/post_repository.dart';

class CreatePostUseCase {
  final PostRepository _repository;
  const CreatePostUseCase(this._repository);

  Future<PostEntity> call({
    required String? caption,
    required String? mediaPath,
    required String type,
  }) =>
      _repository.createPost(caption: caption, mediaPath: mediaPath, type: type);
}
