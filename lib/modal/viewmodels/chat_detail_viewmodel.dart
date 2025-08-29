import 'package:flutter/foundation.dart';

import '../chat_message.dart';


class ChatDetailViewModel extends ChangeNotifier {
  final String chatId;
  final String name;

  ChatDetailViewModel({required this.chatId, required this.name});

  List<ChatMessage> messages = [
    ChatMessage(
      id: 'm1',
      senderId: 'other',
      text: 'Hey 👋',
      time: DateTime.now().subtract(const Duration(minutes: 5)),
      isMine: false,
    ),
    ChatMessage(
      id: 'm2',
      senderId: 'me',
      text: 'Hello! How are you?',
      time: DateTime.now().subtract(const Duration(minutes: 4)),
      isMine: true,
    ),
  ];

  void sendMessage(String text) {
    if (text.trim().isEmpty) return;
    final msg = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      senderId: 'me',
      text: text,
      time: DateTime.now(),
      isMine: true,
    );
    messages = [...messages, msg];
    notifyListeners();

    // Simulate reply after delay
    Future.delayed(const Duration(seconds: 2), () {
      final reply = ChatMessage(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        senderId: 'other',
        text: 'Got it: "$text"',
        time: DateTime.now(),
        isMine: false,
      );
      messages = [...messages, reply];
      notifyListeners();
    });
  }
}
