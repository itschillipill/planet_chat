part of 'message.dart';

class FileMessage extends Message {
  final String fileUrl;
  final String fileName;

  FileMessage({
    required this.fileName,
    required super.messageId,
    required super.senderId,
    required super.timestamp,
    required this.fileUrl,
    super.type = "file",
  });

  @override
  String toString() => '${super.toString()} File: $fileUrl';

  factory FileMessage.fromJson(Map<String, dynamic> json) {
    return FileMessage(
      messageId: json['id'],
      senderId: json['senderId'],
      timestamp: DateTime.parse(json['timestamp']),
      fileUrl: json['fileUrl'],
      fileName: json['fileName'],
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      'id': messageId,
      'senderId': senderId,
      'timestamp': timestamp.toIso8601String(),
      'fileUrl': fileUrl,
      'fileName': fileName,
      'type': type,
    };
  }
}
