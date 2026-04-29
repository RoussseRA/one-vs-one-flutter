import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/navigation/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../cubits/profile/profile_cubit.dart';
import '../../cubits/profile/profile_state.dart';
import '../../widgets/design_system/buttons/app_button.dart';
import '../../widgets/design_system/enums/button_type.dart';
import '../../widgets/design_system/typography/app_text_widgets.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key, required this.userId});
  final String userId;
  @override State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileCubit>().loadProfile(widget.userId);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (_, state) {
        if (state.isLoading) return const Scaffold(body: Center(child: CircularProgressIndicator()));
        final user = state.data;
        if (user == null) return Scaffold(appBar: AppBar(), body: const Center(child: TextBodyMedium('Usuario no encontrado')));

        final isMe = widget.userId == 'me';

        return Scaffold(
          body: CustomScrollView(
            slivers: [
              // Hero header
              SliverAppBar(
                expandedHeight: 200,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [AppColors.brandNavy, AppColors.neutral950])),
                    child: Center(
                      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                        const SizedBox(height: 48),
                        CircleAvatar(radius: 40, backgroundColor: AppColors.brandOrange,
                          backgroundImage: user.avatarUrl != null ? NetworkImage(user.avatarUrl!) : null,
                          child: user.avatarUrl == null ? Text(user.name[0], style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w700)) : null),
                        const SizedBox(height: 8),
                        TextTitleLarge(user.name, color: Colors.white),
                        TextBodySmall('@${user.username}', color: Colors.white70),
                      ]),
                    ),
                  ),
                ),
                actions: isMe ? [IconButton(icon: const Icon(Icons.edit), onPressed: () => context.push(Routes.editProfile))] : null,
              ),

              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Stats row
                      Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                        _StatChip(label: 'Publicaciones', value: '${user.postsCount}'),
                        _StatChip(label: 'Seguidores', value: '${user.followersCount}'),
                        _StatChip(label: 'Siguiendo', value: '${user.followingCount}'),
                      ]),
                      const SizedBox(height: 16),

                      // Bio
                      if (user.bio != null) TextBodyMedium(user.bio!),
                      if (user.position != null) ...[const SizedBox(height: 4), Row(children: [const Icon(Icons.sports_basketball, size: 14, color: AppColors.brandOrange), const SizedBox(width: 4), TextBodySmall(user.position!)])],
                      if (user.team != null) ...[const SizedBox(height: 4), Row(children: [const Icon(Icons.group, size: 14, color: AppColors.neutral500), const SizedBox(width: 4), TextBodySmall(user.team!)])],
                      const SizedBox(height: 16),

                      // Action button
                      if (!isMe)
                        AppButton(
                          text: user.isFollowing ? 'Siguiendo' : 'Seguir',
                          type: user.isFollowing ? ButtonType.outlined : ButtonType.primary,
                          onPressed: () => context.read<ProfileCubit>().toggleFollow(user.id, isFollowing: user.isFollowing),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.label, required this.value});
  final String label; final String value;
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      TextHeadlineSmall(value, color: AppColors.brandNavy),
      TextBodySmall(label),
    ]);
  }
}
