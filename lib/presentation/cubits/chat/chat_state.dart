import '../../../domain/entities/message_entity.dart';
import '../../view_status.dart';

class ChatListState extends ViewState<List<ConversationEntity>> {
  const ChatListState({required super.status, super.data, super.errorMessage});
  factory ChatListState.initial() => const ChatListState(status: ViewStatus.initial);
  @override ChatListState copyWith({ViewStatus? status, List<ConversationEntity>? data, String? errorMessage}) =>
      ChatListState(status: status ?? this.status, data: data ?? this.data, errorMessage: errorMessage ?? this.errorMessage);
}

class ChatDetailState extends ViewState<List<MessageEntity>> {
  final String? conversationId;
  const ChatDetailState({required super.status, super.data, super.errorMessage, this.conversationId});
  factory ChatDetailState.initial() => const ChatDetailState(status: ViewStatus.initial);
  @override ChatDetailState copyWith({ViewStatus? status, List<MessageEntity>? data, String? errorMessage, String? conversationId}) =>
      ChatDetailState(status: status ?? this.status, data: data ?? this.data, errorMessage: errorMessage ?? this.errorMessage, conversationId: conversationId ?? this.conversationId);
  @override List<Object?> get props => [...super.props, conversationId];
}
