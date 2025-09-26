import 'package:planet_chat/src/chat/models/messages/message.dart';
import 'package:planet_chat/src/user/app_user.dart';

class Chatroom {
  final AppUser otherUser;
  final List<Message> messages;
  Chatroom({required this.otherUser, required this.messages});

  Map<String, dynamic> toJson() {
    return {
      'otherUser': otherUser.toJson(),
      'messages': messages.map((message) => message.toMap()).toList(),
    };
  }

  factory Chatroom.fromMap(Map<String, dynamic> json) {
    return Chatroom(
      otherUser: AppUser.fromMap(json['otherUser']),
      messages:
          (json['messages'] as List<dynamic>)
              .map((message) => Message.fromJson(message))
              .toList(),
    );
  }

  Chatroom copyWith({AppUser? otherUser, List<Message>? messages}) {
    return Chatroom(
      otherUser: otherUser ?? this.otherUser,
      messages: messages ?? this.messages,
    );
  }
}
