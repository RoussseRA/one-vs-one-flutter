import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/post_entity.dart';
import '../../../domain/usecases/posts/create_post_usecase.dart';
import '../../../domain/usecases/posts/delete_post_usecase.dart';
import '../../../domain/usecases/posts/get_feed_usecase.dart';
import '../../../domain/usecases/posts/like_post_usecase.dart';
import '../../view_status.dart';
import 'feed_state.dart';

class FeedCubit extends Cubit<FeedState> {
  final GetFeedUseCase _getFeed;
  final LikePostUseCase _likePost;
  final CreatePostUseCase _createPost;
  final DeletePostUseCase _deletePost;

  FeedCubit({
    required GetFeedUseCase getFeed,
    required LikePostUseCase likePost,
    required CreatePostUseCase createPost,
    required DeletePostUseCase deletePost,
  })  : _getFeed = getFeed,
        _likePost = likePost,
        _createPost = createPost,
        _deletePost = deletePost,
        super(FeedState.initial());

  Future<void> loadFeed() async {
    emit(state.copyWith(status: ViewStatus.loading, currentPage: 1));
    try {
      final posts = await _getFeed(page: 1);
      emit(state.copyWith(
        status: ViewStatus.loaded,
        data: posts,
        currentPage: 1,
        hasMore: posts.length >= 20,
      ));
    } catch (e) {
      emit(state.copyWith(status: ViewStatus.error, errorMessage: e.toString()));
    }
  }

  Future<void> loadMoreFeed() async {
    if (!state.hasMore || state.isLoading) return;
    final nextPage = state.currentPage + 1;
    try {
      final posts = await _getFeed(page: nextPage);
      emit(state.copyWith(
        status: ViewStatus.loaded,
        data: [...(state.data ?? []), ...posts],
        currentPage: nextPage,
        hasMore: posts.length >= 20,
      ));
    } catch (e) {
      emit(state.copyWith(status: ViewStatus.error, errorMessage: e.toString()));
    }
  }

  Future<void> toggleLike(String postId, {required bool isLiked}) async {
    final posts = state.data;
    if (posts == null) return;
    // Optimistic update
    final updated = posts.map((p) => p.id == postId
        ? p.copyWith(
            isLiked: !isLiked,
            likesCount: isLiked ? p.likesCount - 1 : p.likesCount + 1,
          )
        : p).toList();
    emit(state.copyWith(data: updated));
    try {
      final result = await _likePost(postId, currentlyLiked: isLiked);
      final finalList = (state.data ?? []).map((p) => p.id == postId ? result : p).toList();
      emit(state.copyWith(data: finalList));
    } catch (_) {
      // revert
      emit(state.copyWith(data: posts));
    }
  }

  Future<void> createPost({String? caption, String? mediaPath, required String type}) async {
    emit(state.copyWith(status: ViewStatus.loading));
    try {
      final post = await _createPost(caption: caption, mediaPath: mediaPath, type: type);
      emit(state.copyWith(
        status: ViewStatus.loaded,
        data: [post, ...(state.data ?? [])],
      ));
    } catch (e) {
      emit(state.copyWith(status: ViewStatus.error, errorMessage: e.toString()));
    }
  }

  Future<void> deletePost(String postId) async {
    emit(state.copyWith(status: ViewStatus.loading));
    try {
      await _deletePost(postId);
      final updated = (state.data ?? []).where((p) => p.id != postId).toList();
      emit(state.copyWith(data: updated));
    } catch (e) {
      emit(state.copyWith(status: ViewStatus.error, errorMessage: e.toString()));
    }
  }

  void updatePost(PostEntity post) {
    final updated = (state.data ?? []).map((p) => p.id == post.id ? post : p).toList();
    emit(state.copyWith(data: updated));
  }
}
