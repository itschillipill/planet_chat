part of 'message.dart';

class AudioMessage extends Message {
  final String audioUrl;

  AudioMessage({
    required super.messageId,
    required super.senderId,
    required super.timestamp,
    required this.audioUrl,
    super.type = "audio",
  });

  @override
  String toString() => '${super.toString()} Audio: $audioUrl';

  factory AudioMessage.fromJson(Map<String, dynamic> json) {
    return AudioMessage(
      messageId: json['id'],
      senderId: json['senderId'],
      timestamp: DateTime.parse(json['timestamp']),
      audioUrl: json['audioUrl'],
    );
  }
  @override
  Map<String, dynamic> toMap() {
    return {
      'id': messageId,
      'senderId': senderId,
      'timestamp': timestamp.toIso8601String(),
      'audioUrl': audioUrl,
      'type': type,
    };
  }
}
