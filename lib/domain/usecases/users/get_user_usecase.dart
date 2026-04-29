import '../../entities/user_entity.dart';
import '../../repositories/user_repository.dart';

class GetUserUseCase {
  final UserRepository _repository;
  const GetUserUseCase(this._repository);

  Future<UserEntity> call(String userId) => _repository.getUser(userId);
}
