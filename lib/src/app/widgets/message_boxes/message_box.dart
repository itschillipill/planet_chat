import 'package:flutter/material.dart';
import 'package:planet_chat/src/app/widgets/message_boxes/audio_message_box.dart';
import 'package:planet_chat/src/app/widgets/message_boxes/file_message_box.dart';
import 'package:planet_chat/src/app/widgets/message_boxes/video_message_box.dart';
import 'package:planet_chat/src/chat/models/messages/message.dart';
import 'package:planet_chat/src/user/app_user.dart';

import 'image_message_box.dart';
import 'text_message_box.dart';

class MessageBox extends StatelessWidget {
  final Message message;
  final BoxConstraints constraints;

  const MessageBox({
    super.key,
    required this.message,
    required this.constraints,
  });

  @override
  Widget build(BuildContext context) {
    final myId = AppUser.emptyUser.id;
    final alignment =
        message.senderId == myId ? Alignment.centerRight : Alignment.centerLeft;

    final builders = <Type, Widget Function()>{
      TextMessage:
          () => TextMessageBox(
            alignment: alignment,
            message: message as TextMessage,
            constraints: constraints,
          ),
      ImageMessage:
          () => ImageMessageBox(
            alignment: alignment,
            message: message as ImageMessage,
            constraints: constraints,
          ),
      VideoMessage:
          () => VideoMessageBox(
            alignment: alignment,
            msg: message as VideoMessage,
            constraints: constraints,
          ),
      AudioMessage:
          () => AudioMessageBox(
            alignment: alignment,
            msg: message as AudioMessage,
            constraints: constraints,
          ),
      FileMessage:
          () => FileMessageBox(
            alignment: alignment,
            msg: message as FileMessage,
            constraints: constraints,
          ),
    };

    return builders[message.runtimeType]?.call() ?? const SizedBox.shrink();
  }
}
