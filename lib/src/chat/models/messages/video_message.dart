part of 'message.dart';

class VideoMessage extends Message {
  final String videoUrl;
  final String videoName;

  VideoMessage({
    required super.messageId,
    required super.senderId,
    required super.timestamp,
    required this.videoUrl,
    required this.videoName,
    super.type = "video",
  });

  @override
  String toString() => '${super.toString()} Video: $videoUrl';

  factory VideoMessage.fromJson(Map<String, dynamic> json) {
    return VideoMessage(
      messageId: json['id'],
      senderId: json['senderId'],
      timestamp: DateTime.parse(json['timestamp']),
      videoUrl: json['videoUrl'],
      videoName: json['videoName'],
    );
  }
  @override
  Map<String, dynamic> toMap() {
    return {
      'id': messageId,
      'senderId': senderId,
      'timestamp': timestamp.toIso8601String(),
      'videoUrl': videoUrl,
      'videoName': videoName,
      'type': type,
    };
  }
}
