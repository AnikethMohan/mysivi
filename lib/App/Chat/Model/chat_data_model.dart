enum MessageType { you, receiver }

class ChatMessage {
  final String id;
  final String? text;
  final MessageType? type;
  final DateTime? timestamp;
  final String? senderName;

  ChatMessage({
    required this.id,
    this.text,
    this.type,
    this.timestamp,
    this.senderName,
  });
}
