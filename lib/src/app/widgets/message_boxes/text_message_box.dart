import 'package:flutter/material.dart';
import 'package:planet_chat/src/chat/models/messages/message.dart';

class TextMessageBox extends StatelessWidget {
  final Alignment alignment;
  final TextMessage message;
  final BoxConstraints constraints;

  const TextMessageBox({
    super.key,
    required this.alignment,
    required this.message,
    required this.constraints,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = constraints.maxWidth;
    final maxWidth = screenWidth > 800 ? screenWidth * 0.65 : screenWidth * 0.8;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
      child: Align(
        alignment: alignment,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blueAccent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              message.text,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}
