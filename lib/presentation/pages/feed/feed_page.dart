import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/navigation/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../domain/entities/post_entity.dart';
import '../../../domain/entities/enums/post_type.dart';
import '../../cubits/feed/feed_cubit.dart';
import '../../cubits/feed/feed_state.dart';
import '../../widgets/design_system/typography/app_text_widgets.dart';

class FeedPage extends StatefulWidget {
  const FeedPage({super.key});
  @override State<FeedPage> createState() => _FeedPageState();
}

class _FeedPageState extends State<FeedPage> {
  final _scrollCtrl = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<FeedCubit>().loadFeed();
    _scrollCtrl.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollCtrl.position.pixels >= _scrollCtrl.position.maxScrollExtent - 200) {
      context.read<FeedCubit>().loadMoreFeed();
    }
  }

  @override void dispose() { _scrollCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(mainAxisSize: MainAxisSize.min, children: [
          Container(width: 28, height: 28, decoration: BoxDecoration(color: AppColors.brandNavy, borderRadius: BorderRadius.circular(6)), child: const Icon(Icons.sports_basketball, color: Colors.white, size: 16)),
          const SizedBox(width: 8),
          const TextTitleLarge('ONE VS ONE'),
        ]),
        actions: [
          IconButton(icon: const Icon(Icons.add_box_outlined), onPressed: () => context.push(Routes.createPost)),
        ],
      ),
      body: BlocBuilder<FeedCubit, FeedState>(
        builder: (_, state) {
          if (state.isLoading && state.data == null) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.isError && state.data == null) {
            return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              const Icon(Icons.error_outline, size: 48, color: AppColors.brandRed),
              const SizedBox(height: 12),
              TextBodyMedium(state.errorMessage ?? 'Error'),
              const SizedBox(height: 16),
              TextButton(onPressed: () => context.read<FeedCubit>().loadFeed(), child: const Text('Reintentar')),
            ]));
          }
          final posts = state.data ?? [];
          if (posts.isEmpty) {
            return const Center(child: TextBodyMedium('No hay publicaciones aún'));
          }
          return RefreshIndicator(
            onRefresh: () => context.read<FeedCubit>().loadFeed(),
            child: ListView.builder(
              controller: _scrollCtrl,
              itemCount: posts.length + (state.hasMore ? 1 : 0),
              itemBuilder: (_, i) {
                if (i >= posts.length) return const Padding(padding: EdgeInsets.all(16), child: Center(child: CircularProgressIndicator()));
                return _PostCard(post: posts[i]);
              },
            ),
          );
        },
      ),
    );
  }
}

class _PostCard extends StatelessWidget {
  const _PostCard({required this.post});
  final PostEntity post;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Author row
          ListTile(
            leading: CircleAvatar(
              backgroundColor: AppColors.brandNavy,
              backgroundImage: post.author.avatarUrl != null ? NetworkImage(post.author.avatarUrl!) : null,
              child: post.author.avatarUrl == null ? Text(post.author.name[0], style: const TextStyle(color: Colors.white)) : null,
            ),
            title: TextTitleSmall(post.author.name),
            subtitle: TextBodySmall(post.author.position ?? ''),
            trailing: IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
            onTap: () => context.push(Routes.profilePath(post.author.id)),
          ),

          // Media
          if (post.type != PostType.text && post.mediaUrl != null)
            GestureDetector(
              onTap: () => context.push(Routes.postDetailPath(post.id)),
              child: AspectRatio(
                aspectRatio: 1,
                child: Container(
                  color: AppColors.neutral200,
                  child: Image.network(post.mediaUrl!, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Center(child: Icon(Icons.image_not_supported, size: 48))),
                ),
              ),
            ),

          // Actions row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(children: [
              BlocBuilder<FeedCubit, FeedState>(
                builder: (ctx, _) => IconButton(
                  icon: Icon(post.isLiked ? Icons.favorite : Icons.favorite_border,
                    color: post.isLiked ? AppColors.brandRed : null),
                  onPressed: () => ctx.read<FeedCubit>().toggleLike(post.id, isLiked: post.isLiked),
                ),
              ),
              TextBodySmall('${post.likesCount}'),
              const SizedBox(width: 8),
              IconButton(icon: const Icon(Icons.chat_bubble_outline), onPressed: () => context.push(Routes.postDetailPath(post.id))),
              TextBodySmall('${post.commentsCount}'),
              const Spacer(),
              IconButton(icon: const Icon(Icons.ios_share), onPressed: () {}),
            ]),
          ),

          // Caption
          if (post.caption != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: TextBodyMedium(post.caption!, maxLines: 3),
            ),
        ],
      ),
    );
  }
}
