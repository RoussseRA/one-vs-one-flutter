import '../../entities/user_entity.dart';
import '../../repositories/user_repository.dart';

class UpdateProfileUseCase {
  final UserRepository _repository;
  const UpdateProfileUseCase(this._repository);

  Future<UserEntity> call({
    String? name,
    String? bio,
    String? position,
    String? team,
    String? location,
    List<String>? skills,
    String? avatarPath,
  }) =>
      _repository.updateProfile(
        name: name, bio: bio, position: position,
        team: team, location: location, skills: skills,
        avatarPath: avatarPath,
      );
}
