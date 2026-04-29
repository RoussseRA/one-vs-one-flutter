import '../../../domain/entities/post_entity.dart';
import '../../view_status.dart';

class FeedState extends ViewState<List<PostEntity>> {
  final int currentPage;
  final bool hasMore;

  const FeedState({
    required super.status,
    super.data,
    super.errorMessage,
    this.currentPage = 1,
    this.hasMore = true,
  });

  factory FeedState.initial() => const FeedState(status: ViewStatus.initial);

  @override
  FeedState copyWith({
    ViewStatus? status,
    List<PostEntity>? data,
    String? errorMessage,
    int? currentPage,
    bool? hasMore,
  }) =>
      FeedState(
        status:       status       ?? this.status,
        data:         data         ?? this.data,
        errorMessage: errorMessage ?? this.errorMessage,
        currentPage:  currentPage  ?? this.currentPage,
        hasMore:      hasMore      ?? this.hasMore,
      );

  @override
  List<Object?> get props => [...super.props, currentPage, hasMore];
}
