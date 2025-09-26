import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:planet_chat/src/chat/data/chatroom__fake_data.dart';
import 'package:planet_chat/src/chat/models/chatroom.dart';
import 'package:planet_chat/src/chat/models/messages/message.dart';
import 'package:planet_chat/src/user/app_user.dart';
import 'package:planet_chat/src/utils/storage/storage.dart';
part 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  final Storage storage;
  ChatCubit({required this.storage}) : super(NoSelectedChatRoom()) {
    loadUsers();
  }

  List<AppUser> users = [];
  bool isChatOpen = false;

  Future<void> loadUsers() async {
    users = ChatroomFakeData.fakeUsers;
  }

  Future<void> openChat(AppUser user) async {
    if (state is LoadingChatRoom) return;

    isChatOpen = true;
    emit(LoadingChatRoom());

    // Загрузка чата из хранилища
    final Chatroom chatRoom =
        storage.getString("chatrooms/${user.id}") != null
            ? Chatroom.fromMap(
              jsonDecode(storage.getString("chatrooms/${user.id}")!),
            )
            : ChatroomFakeData.chatrooms.firstWhere(
              (room) => room.otherUser.id == user.id,
              orElse: () => Chatroom(otherUser: user, messages: []),
            );

    emit(ChatRoomReady(chatRoom: chatRoom));
  }

  Future<void> closeCurrentChat() async {
    if (state is LoadingChatRoom) return;
    isChatOpen = false;
    emit(NoSelectedChatRoom());
  }

  void addMessage(Message message) async {
    if (state is LoadingChatRoom) return;
    if (state is ChatRoomReady) {
      final chatRoom = (state as ChatRoomReady).chatRoom;
      final updatedRoom = chatRoom.copyWith(
        messages: [...chatRoom.messages, message],
      );
      await storage.saveString(
        "chatrooms/${chatRoom.otherUser.id}",
        jsonEncode(updatedRoom.toJson()),
      );

      emit(ChatRoomReady(chatRoom: updatedRoom));
    }
  }
}
