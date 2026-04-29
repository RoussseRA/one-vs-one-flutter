import '../../../domain/entities/user_entity.dart';
import '../../view_status.dart';

class ProfileState extends ViewState<UserEntity> {
  const ProfileState({required super.status, super.data, super.errorMessage});

  factory ProfileState.initial() => const ProfileState(status: ViewStatus.initial);

  @override
  ProfileState copyWith({ViewStatus? status, UserEntity? data, String? errorMessage}) =>
      ProfileState(
        status:       status       ?? this.status,
        data:         data         ?? this.data,
        errorMessage: errorMessage ?? this.errorMessage,
      );
}
