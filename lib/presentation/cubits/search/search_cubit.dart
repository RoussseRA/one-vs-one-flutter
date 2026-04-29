import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/users/search_users_usecase.dart';
import '../../view_status.dart';
import 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  final SearchUsersUseCase _searchUsers;

  SearchCubit({required SearchUsersUseCase searchUsers})
      : _searchUsers = searchUsers, super(SearchState.initial());

  Future<void> search(String query) async {
    if (query.trim().isEmpty) {
      emit(SearchState.initial()); return;
    }
    emit(state.copyWith(status: ViewStatus.loading, query: query));
    try {
      final users = await _searchUsers(query);
      emit(state.copyWith(status: ViewStatus.loaded, data: users));
    } catch (e) {
      emit(state.copyWith(status: ViewStatus.error, errorMessage: e.toString()));
    }
  }

  void clear() => emit(SearchState.initial());
}
