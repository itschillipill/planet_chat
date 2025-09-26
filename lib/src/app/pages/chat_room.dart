import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:planet_chat/src/app/pages/chat_room_page.dart';
import 'package:planet_chat/src/chat/cubit/chat_cubit.dart';

class ChatRoom extends StatelessWidget {
  const ChatRoom({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ChatCubit, ChatState>(
      listener: (context, state) {},
      builder: (context, state) {
        Widget child;
        if (state is NoSelectedChatRoom) {
          child = Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: const [
                Text(
                  "You can view your conversation here",
                  style: TextStyle(fontSize: 20),
                  textAlign: TextAlign.center,
                ),
                Text("Tap to Chat to enter a conversation"),
              ],
            ),
          );
        } else if (state is ChatRoomReady) {
          child = ChatRoomPage(state: state);
        } else if (state is ChatRoomError) {
          child = Center(child: Text(state.message));
        } else {
          child = const Center(child: CircularProgressIndicator());
        }

        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          transitionBuilder: (widget, animation) {
            return FadeTransition(opacity: animation, child: widget);
          },
          child: Scaffold(body: child),
        );
      },
    );
  }
}
