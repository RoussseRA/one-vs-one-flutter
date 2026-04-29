import 'package:equatable/equatable.dart';

/// Pure domain entity — no JSON, no framework deps.
class UserEntity extends Equatable {
  final String id;
  final String name;
  final String username;
  final String email;
  final String? avatarUrl;
  final String? bio;
  final String? position;   // Basketball position (PG, SG, SF, PF, C, Coach…)
  final String? team;
  final String? location;
  final List<String> skills;
  final int followersCount;
  final int followingCount;
  final int postsCount;
  final bool isFollowing;
  final bool isVerified;
  final DateTime createdAt;

  const UserEntity({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    this.avatarUrl,
    this.bio,
    this.position,
    this.team,
    this.location,
    this.skills = const [],
    this.followersCount = 0,
    this.followingCount = 0,
    this.postsCount = 0,
    this.isFollowing = false,
    this.isVerified = false,
    required this.createdAt,
  });

  UserEntity copyWith({
    String? id,
    String? name,
    String? username,
    String? email,
    String? avatarUrl,
    String? bio,
    String? position,
    String? team,
    String? location,
    List<String>? skills,
    int? followersCount,
    int? followingCount,
    int? postsCount,
    bool? isFollowing,
    bool? isVerified,
    DateTime? createdAt,
  }) => UserEntity(
    id:             id             ?? this.id,
    name:           name           ?? this.name,
    username:       username       ?? this.username,
    email:          email          ?? this.email,
    avatarUrl:      avatarUrl      ?? this.avatarUrl,
    bio:            bio            ?? this.bio,
    position:       position       ?? this.position,
    team:           team           ?? this.team,
    location:       location       ?? this.location,
    skills:         skills         ?? this.skills,
    followersCount: followersCount ?? this.followersCount,
    followingCount: followingCount ?? this.followingCount,
    postsCount:     postsCount     ?? this.postsCount,
    isFollowing:    isFollowing    ?? this.isFollowing,
    isVerified:     isVerified     ?? this.isVerified,
    createdAt:      createdAt      ?? this.createdAt,
  );

  @override
  List<Object?> get props => [
        id, name, username, email, avatarUrl, bio,
        position, team, location, skills,
        followersCount, followingCount, postsCount,
        isFollowing, isVerified, createdAt,
      ];
}
