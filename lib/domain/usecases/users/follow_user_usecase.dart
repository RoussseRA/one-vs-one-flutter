import '../../repositories/user_repository.dart';

class FollowUserUseCase {
  final UserRepository _repository;
  const FollowUserUseCase(this._repository);

  Future<void> call(String userId, {required bool currentlyFollowing}) =>
      currentlyFollowing
          ? _repository.unfollowUser(userId)
          : _repository.followUser(userId);
}
