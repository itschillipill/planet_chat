part 'text_message.dart';
part 'image_message.dart';
part 'video_message.dart';
part 'audio_message.dart';
part 'file_message.dart';

abstract class Message {
  final String type;
  final String messageId;
  final String senderId;
  final DateTime timestamp;

  Message({
    required this.type,
    required this.messageId,
    required this.senderId,
    required this.timestamp,
  });

  @override
  String toString() {
    return 'Message(id: $messageId, sender: $senderId, time: $timestamp)';
  }

  factory Message.fromJson(Map<String, dynamic> json) {
    switch (json['type']) {
      case 'text':
        return TextMessage.fromJson(json);
      case 'image':
        return ImageMessage.fromJson(json);
      case 'video':
        return VideoMessage.fromJson(json);
      case 'audio':
        return AudioMessage.fromJson(json);
      case 'file':
        return FileMessage.fromJson(json);
      default:
        throw Exception('Unknown message type: ${json['type']}');
    }
  }
  Map<String, dynamic> toMap();
}
