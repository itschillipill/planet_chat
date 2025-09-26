part of 'chat_cubit.dart';

class ChatState {}

class NoSelectedChatRoom extends ChatState {}

class LoadingChatRoom extends ChatState {}

class ChatRoomReady extends ChatState {
  final Chatroom chatRoom;

  ChatRoomReady({required this.chatRoom});
}

class ChatRoomError extends ChatState {
  final String message;

  ChatRoomError({required this.message});
}
