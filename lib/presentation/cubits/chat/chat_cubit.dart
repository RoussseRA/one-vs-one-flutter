import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/repositories/chat_repository.dart';
import '../../view_status.dart';
import 'chat_state.dart';

class ChatListCubit extends Cubit<ChatListState> {
  final ChatRepository _repo;
  ChatListCubit({required ChatRepository chatRepository}) : _repo = chatRepository, super(ChatListState.initial());

  Future<void> loadConversations() async {
    emit(state.copyWith(status: ViewStatus.loading));
    try {
      final convs = await _repo.getConversations();
      emit(state.copyWith(status: ViewStatus.loaded, data: convs));
    } catch (e) {
      emit(state.copyWith(status: ViewStatus.error, errorMessage: e.toString()));
    }
  }
}

class ChatDetailCubit extends Cubit<ChatDetailState> {
  final ChatRepository _repo;
  ChatDetailCubit({required ChatRepository chatRepository}) : _repo = chatRepository, super(ChatDetailState.initial());

  Future<void> loadMessages(String conversationId) async {
    emit(state.copyWith(status: ViewStatus.loading, conversationId: conversationId));
    try {
      final msgs = await _repo.getMessages(conversationId);
      emit(state.copyWith(status: ViewStatus.loaded, data: msgs));
    } catch (e) {
      emit(state.copyWith(status: ViewStatus.error, errorMessage: e.toString()));
    }
  }

  Future<void> sendMessage(String text) async {
    final convId = state.conversationId;
    if (convId == null) return;
    try {
      final msg = await _repo.sendMessage(conversationId: convId, text: text);
      emit(state.copyWith(data: [...(state.data ?? []), msg]));
    } catch (e) {
      emit(state.copyWith(status: ViewStatus.error, errorMessage: e.toString()));
    }
  }
}
