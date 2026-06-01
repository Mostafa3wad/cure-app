part of 'chat_cubit.dart';

abstract class ChatState extends Equatable {
  const ChatState();

  @override
  List<Object> get props => [];
}

class ChatInitial extends ChatState {}

class ChatSelected extends ChatState {
  final List<String> selectedIndex;
  const ChatSelected(this.selectedIndex);

  @override
  List<Object> get props => [selectedIndex];
}

final class ChatLoading extends ChatState {}

class ChatLoaded extends ChatState {
  final List<ChatListEntity> chats;
  const ChatLoaded(this.chats);
  @override
  List<Object> get props => [chats];
}

class ChatFavouriteLoaded extends ChatState {
  final List<ChatListEntity> chats;
  const ChatFavouriteLoaded(this.chats);
  @override
  List<Object> get props => [chats];
}

class ChatUnreadLoaded extends ChatState {
  final List<ChatListEntity> chats;
  const ChatUnreadLoaded(this.chats);
  @override
  List<Object> get props => [chats];
}

class ChatCashLoaded extends ChatState {
  final List<ChatListEntity> chats;
  const ChatCashLoaded(this.chats);
  @override
  List<Object> get props => [chats];
}

class ChatSearchLoaded extends ChatState {
  final List<ChatListEntity> chats;
  const ChatSearchLoaded(this.chats);
  @override
  List<Object> get props => [chats];
}

class ChatSearchLoading extends ChatState {}

class ChatSearch extends ChatState {}

class ChatSearchHistoryLoaded extends ChatState {}

class StartChatLoading extends ChatState {}

class GetMessagesSuccess extends ChatState {
  final ChatDetailsEntity messages;
  const GetMessagesSuccess(this.messages);
  @override
  List<Object> get props => [messages];
}

class GetCashMessagesSuccess extends ChatState {
  final List<MessageEntity> messages;
  const GetCashMessagesSuccess(this.messages);
  @override
  List<Object> get props => [messages];
}

class SendMessageLoading extends ChatState {}

//  realtime
class ChatConnecting extends ChatState {
  const ChatConnecting();
}

class ChatConnected extends ChatState {
  const ChatConnected();
}

class ChatIncomingMessage extends ChatState {
  final MessageEntity message;
  const ChatIncomingMessage(this.message);
  @override
  List<Object> get props => [message];
}

// Error
class ChatError extends ChatState {
  final String message;
  const ChatError(this.message);
  @override
  List<Object> get props => [message];
}

class ChatConnectError extends ChatState {
  final String message;
  const ChatConnectError(this.message);
  @override
  List<Object> get props => [message];
}

class LoadChatError extends ChatState {
  final String message;
  const LoadChatError(this.message);
  @override
  List<Object> get props => [message];
}

class LoadChatUnreadError extends ChatState {
  final String message;
  const LoadChatUnreadError(this.message);
  @override
  List<Object> get props => [message];
}
