import 'package:flutter/material.dart';

import '../../../chat/models/messages/message.dart' show AudioMessage;

class AudioMessageBox extends StatelessWidget {
  final AudioMessage msg;
  final Alignment alignment;
  final BoxConstraints constraints;
  const AudioMessageBox({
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
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.orange,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.audiotrack, color: Colors.white),
              SizedBox(width: 8),
              Text("Audio message", style: TextStyle(color: Colors.white)),
            ],
          ),
        ),
      ),
    );
  }
}
