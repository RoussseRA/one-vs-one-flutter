import '../../../domain/entities/comment_entity.dart';
import '../../../domain/entities/post_entity.dart';
import '../../view_status.dart';

class PostDetailData {
  final PostEntity post;
  final List<CommentEntity> comments;
  const PostDetailData({required this.post, required this.comments});
}

class PostDetailState extends ViewState<PostDetailData> {
  final bool isSubmittingComment;

  const PostDetailState({
    required super.status,
    super.data,
    super.errorMessage,
    this.isSubmittingComment = false,
  });

  factory PostDetailState.initial() =>
      const PostDetailState(status: ViewStatus.initial);

  @override
  PostDetailState copyWith({
    ViewStatus? status,
    PostDetailData? data,
    String? errorMessage,
    bool? isSubmittingComment,
  }) => PostDetailState(
    status:               status               ?? this.status,
    data:                 data                 ?? this.data,
    errorMessage:         errorMessage         ?? this.errorMessage,
    isSubmittingComment:  isSubmittingComment  ?? this.isSubmittingComment,
  );

  @override
  List<Object?> get props => [...super.props, isSubmittingComment];
}
