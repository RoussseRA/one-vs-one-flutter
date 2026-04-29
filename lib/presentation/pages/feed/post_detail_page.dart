import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/navigation/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../domain/entities/comment_entity.dart';
import '../../../domain/entities/enums/post_type.dart';
import '../../../domain/entities/post_entity.dart';
import '../../cubits/auth/auth_cubit.dart';
import '../../cubits/post_detail/post_detail_cubit.dart';
import '../../cubits/post_detail/post_detail_state.dart';
import '../../widgets/design_system/inputs/app_text_field.dart';
import '../../widgets/design_system/typography/app_text_widgets.dart';

class PostDetailPage extends StatefulWidget {
  const PostDetailPage({super.key, required this.postId});
  final String postId;
  @override State<PostDetailPage> createState() => _PostDetailPageState();
}

class _PostDetailPageState extends State<PostDetailPage> {
  final _commentCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<PostDetailCubit>().loadPostDetail(widget.postId);
  }

  @override
  void dispose() { _commentCtrl.dispose(); super.dispose(); }

  void _submitComment() {
    final text = _commentCtrl.text.trim();
    if (text.isEmpty) return;
    context.read<PostDetailCubit>().addComment(widget.postId, text);
    _commentCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const TextTitleMedium('Publicación')),
      body: BlocBuilder<PostDetailCubit, PostDetailState>(
        builder: (_, state) {
          if (state.isLoading) return const Center(child: CircularProgressIndicator());
          if (state.isError) return Center(child: TextBodyMedium(state.errorMessage ?? 'Error'));
          final detail = state.data;
          if (detail == null) return const SizedBox.shrink();

          return Column(children: [
            Expanded(
              child: ListView(children: [
                _PostHeader(post: detail.post),
                const Divider(height: 1),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: TextLabelMedium('COMENTARIOS'),
                ),
                if (detail.comments.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Center(child: TextBodyMedium('Sé el primero en comentar')),
                  )
                else
                  for (final c in detail.comments) _CommentTile(comment: c),
              ]),
            ),
            const Divider(height: 1),
            _CommentInput(
              controller: _commentCtrl,
              isLoading: state.isSubmittingComment,
              onSubmit: _submitComment,
            ),
          ]);
        },
      ),
    );
  }
}

class _PostHeader extends StatelessWidget {
  const _PostHeader({required this.post});
  final PostEntity post;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.brandNavy,
          backgroundImage: post.author.avatarUrl != null ? NetworkImage(post.author.avatarUrl!) : null,
          child: post.author.avatarUrl == null
              ? Text(post.author.name[0], style: const TextStyle(color: Colors.white))
              : null,
        ),
        title: TextTitleSmall(post.author.name),
        subtitle: TextBodySmall(post.author.position ?? '@${post.author.username}'),
        onTap: () => context.push(Routes.profilePath(post.author.id)),
      ),
      if (post.type != PostType.text && post.mediaUrl != null)
        AspectRatio(
          aspectRatio: 1,
          child: Container(
            color: AppColors.neutral200,
            child: Image.network(
              post.mediaUrl!,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const Center(child: Icon(Icons.image_not_supported, size: 48)),
            ),
          ),
        ),
      if (post.caption != null)
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: TextBodyMedium(post.caption!),
        ),
    ]);
  }
}

class _CommentTile extends StatelessWidget {
  const _CommentTile({required this.comment});
  final CommentEntity comment;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: AppColors.neutral300,
        backgroundImage: comment.author.avatarUrl != null ? NetworkImage(comment.author.avatarUrl!) : null,
        child: comment.author.avatarUrl == null
            ? Text(comment.author.name[0], style: const TextStyle(color: AppColors.neutral700))
            : null,
      ),
      title: TextTitleSmall(comment.author.name),
      subtitle: TextBodyMedium(comment.text),
    );
  }
}

class _CommentInput extends StatelessWidget {
  const _CommentInput({required this.controller, required this.isLoading, required this.onSubmit});
  final TextEditingController controller;
  final bool isLoading;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(12, 8, 12, 8 + MediaQuery.of(context).viewInsets.bottom),
      child: Row(children: [
        Expanded(
          child: AppTextField(
            controller: controller,
            hint: 'Escribe un comentario...',
            textInputAction: TextInputAction.send,
            onSubmitted: (_) => onSubmit(),
          ),
        ),
        const SizedBox(width: 8),
        isLoading
            ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2))
            : IconButton(
                icon: const Icon(Icons.send, color: AppColors.brandNavy),
                onPressed: onSubmit,
              ),
      ]),
    );
  }
}
