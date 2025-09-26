import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:planet_chat/src/app/widgets/message_text_field.dart';
import 'package:planet_chat/src/auth/cubit/auth_cubit.dart';
import 'package:planet_chat/src/chat/cubit/chat_cubit.dart';
import '../../chat/models/messages/message.dart';
import '../dependencies/widgets/dependencies_scope.dart';
import '../widgets/message_boxes/message_box.dart';

part '../helpers/attach_file.dart';

class ChatRoomPage extends StatefulWidget {
  final ChatRoomReady state;
  const ChatRoomPage({super.key, required this.state});

  @override
  State<ChatRoomPage> createState() => _ChatRoomPageState();
}

class _ChatRoomPageState extends State<ChatRoomPage> {
  final TextEditingController messageController = TextEditingController();

  void unfocus() => FocusScope.of(context).unfocus();

  void sendTextMessage(
    BuildContext context,
    AuthCubit authCubit,
    ChatCubit chatCubit,
  ) {
    if (messageController.text.isEmpty) return;

    unfocus();

    chatCubit.addMessage(
      TextMessage(
        messageId: DateTime.now().millisecondsSinceEpoch.toString(),
        senderId: authCubit.currentUser()!.id,
        timestamp: DateTime.now(),
        text: messageController.text,
      ),
    );

    messageController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final chatRoom = widget.state.chatRoom;
    final user = chatRoom.otherUser;
    final messages = chatRoom.messages.reversed.toList();
    final dependencies = DependenciesScope.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        return GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: unfocus,
          child: WillPopScope(
            onWillPop: () async {
              dependencies.chatCubit.closeCurrentChat();
              return false;
            },
            child: Scaffold(
              appBar: AppBar(
                surfaceTintColor: Colors.transparent,
                elevation: 0,
                backgroundColor: Colors.transparent,
                leading: IconButton(
                  onPressed: dependencies.chatCubit.closeCurrentChat,
                  icon: const Icon(Icons.arrow_back),
                ),
                title: _ChatRoomTitle(userName: "${user.name}"),
              ),
              body: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Expanded(
                      child: MessageList(
                        messages: messages,
                        constraints: constraints,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: MessageTextField(
                        messageController: messageController,
                        sendMessage:
                            () async => sendTextMessage(
                              context,
                              dependencies.authCubit,
                              dependencies.chatCubit,
                            ),
                        toggleAttachButton: () => _attachFile(context),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ChatRoomTitle extends StatelessWidget {
  final String userName;
  const _ChatRoomTitle({required this.userName});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8,
      children: [
        const CircleAvatar(radius: 20),
        Text(userName, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}

class MessageList extends StatelessWidget {
  final List<Message> messages;
  final BoxConstraints constraints;

  const MessageList({
    super.key,
    required this.messages,
    required this.constraints,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      reverse: true,
      itemCount: messages.length,
      itemBuilder: (context, index) {
        return MessageBox(message: messages[index], constraints: constraints);
      },
    );
  }
}
