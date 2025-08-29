import 'package:flutter/foundation.dart';

class ChatItem {
  final String id;
  final String name;
  final String lastMessage;
  final DateTime time;
  ChatItem({required this.id, required this.name, required this.lastMessage, required this.time});
}

class ChatViewModel extends ChangeNotifier {
  // Mock chats
  List<ChatItem> chats = [
    ChatItem(id: '1', name: 'Aarav', lastMessage: 'Let’s meet at 5?', time: DateTime.now().subtract(const Duration(minutes: 12))),
    ChatItem(id: '2', name: 'Mia', lastMessage: 'Sent the file ✔', time: DateTime.now().subtract(const Duration(hours: 2))),
    ChatItem(id: '3', name: 'Yash', lastMessage: '😂😂', time: DateTime.now().subtract(const Duration(days: 1))),
  ];

  void addMockMessageOnTop() {
    chats = [
      ChatItem(id: DateTime.now().millisecondsSinceEpoch.toString(), name: 'New Chat', lastMessage: 'Hey there!', time: DateTime.now()),
      ...chats,
    ];
    notifyListeners();
  }
}
