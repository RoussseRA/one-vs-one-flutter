import '../../entities/user_entity.dart';
import '../../repositories/user_repository.dart';

class SearchUsersUseCase {
  final UserRepository _repository;
  const SearchUsersUseCase(this._repository);

  Future<List<UserEntity>> call(String query, {int page = 1}) =>
      _repository.searchUsers(query, page: page);
}
