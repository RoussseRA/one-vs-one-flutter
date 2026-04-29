import '../../../domain/entities/user_entity.dart';
import '../../view_status.dart';

class SearchState extends ViewState<List<UserEntity>> {
  final String query;
  const SearchState({required super.status, super.data, super.errorMessage, this.query = ''});

  factory SearchState.initial() => const SearchState(status: ViewStatus.initial);

  @override
  SearchState copyWith({ViewStatus? status, List<UserEntity>? data, String? errorMessage, String? query}) =>
      SearchState(status: status ?? this.status, data: data ?? this.data, errorMessage: errorMessage ?? this.errorMessage, query: query ?? this.query);

  @override List<Object?> get props => [...super.props, query];
}
