import '../../domain/entities/user_entity.dart';

/// Data model that extends [UserEntity] with JSON (de)serialisation.
class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.name,
    required super.username,
    required super.email,
    super.avatarUrl,
    super.bio,
    super.position,
    super.team,
    super.location,
    super.skills,
    super.followersCount,
    super.followingCount,
    super.postsCount,
    super.isFollowing,
    super.isVerified,
    required super.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id:             json['id'] as String,
        name:           json['name'] as String,
        username:       json['username'] as String,
        email:          json['email'] as String,
        avatarUrl:      json['avatar_url'] as String?,
        bio:            json['bio'] as String?,
        position:       json['position'] as String?,
        team:           json['team'] as String?,
        location:       json['location'] as String?,
        skills:         (json['skills'] as List<dynamic>?)
                            ?.map((e) => e as String)
                            .toList() ?? [],
        followersCount: json['followers_count'] as int? ?? 0,
        followingCount: json['following_count'] as int? ?? 0,
        postsCount:     json['posts_count'] as int? ?? 0,
        isFollowing:    json['is_following'] as bool? ?? false,
        isVerified:     json['is_verified'] as bool? ?? false,
        createdAt:      DateTime.parse(json['created_at'] as String),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'username': username,
        'email': email,
        'avatar_url': avatarUrl,
        'bio': bio,
        'position': position,
        'team': team,
        'location': location,
        'skills': skills,
        'followers_count': followersCount,
        'following_count': followingCount,
        'posts_count': postsCount,
        'is_following': isFollowing,
        'is_verified': isVerified,
        'created_at': createdAt.toIso8601String(),
      };

  factory UserModel.fromEntity(UserEntity e) => UserModel(
        id: e.id, name: e.name, username: e.username, email: e.email,
        avatarUrl: e.avatarUrl, bio: e.bio, position: e.position,
        team: e.team, location: e.location, skills: e.skills,
        followersCount: e.followersCount, followingCount: e.followingCount,
        postsCount: e.postsCount, isFollowing: e.isFollowing,
        isVerified: e.isVerified, createdAt: e.createdAt,
      );
}
