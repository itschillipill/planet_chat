import 'package:flutter/material.dart';

class MessageTextField extends StatelessWidget {
  final TextEditingController messageController;
  final Future<void> Function() sendMessage;
  final void Function() toggleAttachButton;
  const MessageTextField({
    super.key,
    required this.messageController,
    required this.sendMessage,
    required this.toggleAttachButton,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: messageController,
      onSubmitted: (value) => sendMessage(),
      decoration: InputDecoration(
        hintText: "Type a message...",
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        prefixIcon: IconButton(
          onPressed: toggleAttachButton,
          icon: Icon(Icons.add),
        ),
        suffixIcon: IconButton(
          onPressed: sendMessage,
          icon: const Icon(Icons.send),
        ),
      ),
    );
  }
}
