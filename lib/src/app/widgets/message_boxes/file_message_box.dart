import 'package:flutter/material.dart';
import 'package:planet_chat/src/chat/models/messages/message.dart'
    show FileMessage;

class FileMessageBox extends StatelessWidget {
  final FileMessage msg;
  final Alignment alignment;
  final BoxConstraints constraints;

  const FileMessageBox({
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
            color: Colors.green,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.insert_drive_file, color: Colors.white),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  msg.fileName,
                  style: const TextStyle(color: Colors.white),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
