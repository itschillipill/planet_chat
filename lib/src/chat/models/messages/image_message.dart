part of 'message.dart';

class ImageMessage extends Message {
  final List<String> imageUrls;

  ImageMessage({
    required super.messageId,
    required super.senderId,
    required super.timestamp,
    required this.imageUrls,
    super.type = "image",
  });

  @override
  String toString() => '${super.toString()} Images: $imageUrls';

  factory ImageMessage.fromJson(Map<String, dynamic> json) {
    return ImageMessage(
      messageId: json['id'],
      senderId: json['senderId'],
      timestamp: DateTime.parse(json['timestamp']),
      imageUrls: List<String>.from(json['imageUrls']),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'id': messageId,
      'senderId': senderId,
      'timestamp': timestamp.toIso8601String(),
      'imageUrls': imageUrls,
      'type': type,
    };
  }
}
