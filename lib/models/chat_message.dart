
class ChatMessage {
  final String text;
  final String time;
  final bool isIncoming;

  const ChatMessage({
    required this.text,
    required this.time,
    required this.isIncoming,
  });
}
