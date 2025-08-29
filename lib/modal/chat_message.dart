class ChatMessage {
  final String id;
  final String senderId;
  final String text;
  final DateTime time;
  final bool isMine;

  ChatMessage({
    required this.id,
    required this.senderId,
    required this.text,
    required this.time,
    required this.isMine,
  });
}
