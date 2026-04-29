import '../../../domain/entities/user_entity.dart';
import '../../../domain/repositories/user_repository.dart';
import '../../datasources/remote/user_remote_datasource.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource _remote;
  const UserRepositoryImpl(this._remote);

  @override Future<UserEntity> getUser(String userId) => _remote.getUser(userId);
  @override Future<UserEntity> updateProfile({String? name, String? bio, String? position, String? team, String? location, List<String>? skills, String? avatarPath}) => _remote.updateProfile(name: name, bio: bio, position: position, team: team, location: location, skills: skills, avatarPath: avatarPath);
  @override Future<void> followUser(String userId) => _remote.followUser(userId);
  @override Future<void> unfollowUser(String userId) => _remote.unfollowUser(userId);
  @override Future<List<UserEntity>> searchUsers(String query, {int page = 1}) => _remote.searchUsers(query, page: page);
  @override Future<List<UserEntity>> getFollowers(String userId, {int page = 1}) => _remote.getFollowers(userId, page: page);
  @override Future<List<UserEntity>> getFollowing(String userId, {int page = 1}) => _remote.getFollowing(userId, page: page);
}
