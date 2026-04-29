import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/users/follow_user_usecase.dart';
import '../../../domain/usecases/users/get_user_usecase.dart';
import '../../../domain/usecases/users/update_profile_usecase.dart';
import '../../view_status.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final GetUserUseCase _getUser;
  final UpdateProfileUseCase _updateProfile;
  final FollowUserUseCase _followUser;

  ProfileCubit({
    required GetUserUseCase getUser,
    required UpdateProfileUseCase updateProfile,
    required FollowUserUseCase followUser,
  })  : _getUser = getUser,
        _updateProfile = updateProfile,
        _followUser = followUser,
        super(ProfileState.initial());

  Future<void> loadProfile(String userId) async {
    emit(state.copyWith(status: ViewStatus.loading));
    try {
      final user = await _getUser(userId);
      emit(state.copyWith(status: ViewStatus.loaded, data: user));
    } catch (e) {
      emit(state.copyWith(status: ViewStatus.error, errorMessage: e.toString()));
    }
  }

  Future<void> updateProfile({String? name, String? bio, String? position, String? team, String? location, List<String>? skills, String? avatarPath}) async {
    emit(state.copyWith(status: ViewStatus.loading));
    try {
      final user = await _updateProfile(name: name, bio: bio, position: position, team: team, location: location, skills: skills, avatarPath: avatarPath);
      emit(state.copyWith(status: ViewStatus.loaded, data: user));
    } catch (e) {
      emit(state.copyWith(status: ViewStatus.error, errorMessage: e.toString()));
    }
  }

  Future<void> toggleFollow(String userId, {required bool isFollowing}) async {
    final current = state.data;
    if (current == null) return;
    try {
      await _followUser(userId, currentlyFollowing: isFollowing);
      // Reload to get updated follower counts
      await loadProfile(userId);
    } catch (e) {
      emit(state.copyWith(status: ViewStatus.error, errorMessage: e.toString()));
    }
  }
}
