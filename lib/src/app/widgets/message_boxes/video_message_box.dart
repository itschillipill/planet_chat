import 'package:flutter/material.dart';
import 'package:planet_chat/src/chat/models/messages/message.dart'
    show VideoMessage;

class VideoMessageBox extends StatelessWidget {
  final VideoMessage msg;
  final Alignment alignment;
  final BoxConstraints constraints;
  const VideoMessageBox({
    super.key,
    required this.msg,
    required this.alignment,
    required this.constraints,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
      child: Align(
        alignment: alignment,
        child: Container(
          width: 200,
          height: 120,
          color: Colors.black,
          child: const Center(
            child: Icon(Icons.play_arrow, color: Colors.white, size: 40),
          ),
        ),
      ),
    );
  }
}
