import '../../entities/post_entity.dart';
import '../../repositories/post_repository.dart';

class GetFeedUseCase {
  final PostRepository _repository;
  const GetFeedUseCase(this._repository);

  Future<List<PostEntity>> call({int page = 1}) =>
      _repository.getFeed(page: page);
}
