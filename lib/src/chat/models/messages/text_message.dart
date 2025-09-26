part of 'message.dart';

class TextMessage extends Message {
  final String text;

  TextMessage({
    required super.messageId,
    required super.senderId,
    required super.timestamp,
    required this.text,
    super.type = "text",
  });

  @override
  String toString() => '${super.toString()} Text: $text';

  factory TextMessage.fromJson(Map<String, dynamic> json) {
    return TextMessage(
      messageId: json['id'],
      senderId: json['senderId'],
      timestamp: DateTime.parse(json['timestamp']),
      text: json['text'],
    );
  }
  @override
  Map<String, dynamic> toMap() {
    return {
      'id': messageId,
      'senderId': senderId,
      'timestamp': timestamp.toIso8601String(),
      'text': text,
      'type': type,
    };
  }
}
