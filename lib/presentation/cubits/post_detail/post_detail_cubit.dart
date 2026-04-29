import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/posts/add_comment_usecase.dart';
import '../../../domain/usecases/posts/get_comments_usecase.dart';
import '../../../domain/usecases/posts/get_post_usecase.dart';
import '../../view_status.dart';
import 'post_detail_state.dart';

class PostDetailCubit extends Cubit<PostDetailState> {
  final GetPostUseCase _getPost;
  final GetCommentsUseCase _getComments;
  final AddCommentUseCase _addComment;

  PostDetailCubit({
    required GetPostUseCase getPost,
    required GetCommentsUseCase getComments,
    required AddCommentUseCase addComment,
  })  : _getPost = getPost,
        _getComments = getComments,
        _addComment = addComment,
        super(PostDetailState.initial());

  Future<void> loadPostDetail(String postId) async {
    emit(state.copyWith(status: ViewStatus.loading));
    try {
      final [post, comments] = await Future.wait([
        _getPost(postId),
        _getComments(postId),
      ]);
      emit(state.copyWith(
        status: ViewStatus.loaded,
        data: PostDetailData(post: post as dynamic, comments: comments as dynamic),
      ));
    } catch (e) {
      emit(state.copyWith(status: ViewStatus.error, errorMessage: e.toString()));
    }
  }

  Future<void> addComment(String postId, String text) async {
    if (state.data == null) return;
    emit(state.copyWith(isSubmittingComment: true));
    try {
      final comment = await _addComment(postId, text);
      final updated = PostDetailData(
        post:     state.data!.post,
        comments: [...state.data!.comments, comment],
      );
      emit(state.copyWith(
        status: ViewStatus.loaded,
        data: updated,
        isSubmittingComment: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: ViewStatus.error,
        errorMessage: e.toString(),
        isSubmittingComment: false,
      ));
    }
  }
}
