import 'package:planet_chat/src/chat/models/chatroom.dart';
import 'package:planet_chat/src/chat/models/messages/message.dart';
import 'package:planet_chat/src/user/app_user.dart';

class ChatroomFakeData {
  final AppUser me = AppUser.emptyUser;

  static final List<AppUser> fakeUsers = [
    AppUser(
      id: "u1",
      name: "Alice",
      imageUrl: "https://i.pravatar.cc/150?img=1",
      email: "alice@example.com",
    ),
    AppUser(
      id: "u2",
      name: "Bob",
      imageUrl: "https://i.pravatar.cc/150?img=2",
      email: "bob@example.com",
    ),
    AppUser(
      id: "u3",
      name: "Charlie",
      imageUrl: "https://i.pravatar.cc/150?img=3",
      email: "charlie@example.com",
    ),
    AppUser(
      id: "u4",
      name: "Diana",
      imageUrl: "https://i.pravatar.cc/150?img=4",
      email: "diana@example.com",
    ),
    AppUser(
      id: "u5",
      name: "Eve",
      imageUrl: "https://i.pravatar.cc/150?img=5",
      email: "eve@example.com",
    ),
  ];

  static final List<Chatroom> chatrooms = [
    Chatroom(
      otherUser: fakeUsers[0],
      messages: [
        TextMessage(
          messageId: "m1",
          senderId: fakeUsers[0].id,
          timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
          text: "Hey, how are you?",
        ),
        TextMessage(
          messageId: "m2",
          senderId: AppUser.emptyUser.id,
          timestamp: DateTime.now().subtract(const Duration(minutes: 4)),
          text: "I’m good! You?",
        ),
      ],
    ),
    Chatroom(
      otherUser: fakeUsers[1],
      messages: [
        TextMessage(
          messageId: "m3",
          senderId: fakeUsers[1].id,
          timestamp: DateTime.now().subtract(const Duration(hours: 1)),
          text: "Did you finish the project?",
        ),
        TextMessage(
          messageId: "m4",
          senderId: AppUser.emptyUser.id,
          timestamp: DateTime.now().subtract(
            const Duration(hours: 1, minutes: 55),
          ),
          text: "Almost done, will send soon!",
        ),
      ],
    ),
    Chatroom(
      otherUser: fakeUsers[2],
      messages: [
        TextMessage(
          messageId: "m5",
          senderId: fakeUsers[2].id,
          timestamp: DateTime.now().subtract(const Duration(days: 1)),
          text: "Wanna grab a coffee tomorrow?",
        ),
        TextMessage(
          messageId: "m6",
          senderId: AppUser.emptyUser.id,
          timestamp: DateTime.now().subtract(
            const Duration(days: 1, hours: 23),
          ),
          text: "Sure, sounds good ☕",
        ),
      ],
    ),
    Chatroom(
      otherUser: fakeUsers[3],
      messages: [
        TextMessage(
          messageId: "m7",
          senderId: fakeUsers[3].id,
          timestamp: DateTime.now().subtract(const Duration(days: 2)),
          text: "Happy Birthday! 🎉",
        ),
        TextMessage(
          messageId: "m8",
          senderId: AppUser.emptyUser.id,
          timestamp: DateTime.now().subtract(
            const Duration(days: 2, hours: 23),
          ),
          text: "Thank you ❤️",
        ),
      ],
    ),
    Chatroom(
      otherUser: fakeUsers[4],
      messages: [
        TextMessage(
          messageId: "m9",
          senderId: fakeUsers[4].id,
          timestamp: DateTime.now().subtract(const Duration(days: 3)),
          text: "Are we still on for Saturday?",
        ),
        TextMessage(
          messageId: "m10",
          senderId: AppUser.emptyUser.id,
          timestamp: DateTime.now().subtract(
            const Duration(days: 3, hours: 22),
          ),
          text: "Yep! Can’t wait 😎",
        ),
      ],
    ),
  ];
}
