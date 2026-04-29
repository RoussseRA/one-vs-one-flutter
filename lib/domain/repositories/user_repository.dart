import '../entities/user_entity.dart';

abstract interface class UserRepository {
  Future<UserEntity> getUser(String userId);

  Future<UserEntity> updateProfile({
    String? name,
    String? bio,
    String? position,
    String? team,
    String? location,
    List<String>? skills,
    String? avatarPath,
  });

  Future<void> followUser(String userId);

  Future<void> unfollowUser(String userId);

  Future<List<UserEntity>> searchUsers(String query, {int page = 1});

  Future<List<UserEntity>> getFollowers(String userId, {int page = 1});

  Future<List<UserEntity>> getFollowing(String userId, {int page = 1});
}
