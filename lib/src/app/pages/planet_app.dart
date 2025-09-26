import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:planet_chat/src/app/pages/chatlist.dart';
import 'package:planet_chat/src/chat/cubit/chat_cubit.dart';
import 'chat_room.dart';

class PlanetApp extends StatelessWidget {
  const PlanetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth > 800;
        return isDesktop
            ? Row(
              children: [
                Expanded(flex: 2, child: Chatlist(constraints: constraints)),
                Expanded(flex: 3, child: ChatRoom()),
              ],
            )
            : context.watch<ChatCubit>().isChatOpen
            ? ChatRoom()
            : Chatlist(constraints: constraints);
      },
    );
  }
}
