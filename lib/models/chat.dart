class ChatMessage {
  final String text;
  final bool isMe;
  final String time;
  final bool isLocation;
  final String? locationText;

  ChatMessage({
    required this.text,
    required this.isMe,
    required this.time,
    this.isLocation = false,
    this.locationText,
  });
}

class ChatItem {
  final String id;
  final String name;
  final String initials;
  final int gradIndex;
  final bool online;
  final String listing;
  final String preview;
  final String time;
  final int unread;

  ChatItem({
    required this.id,
    required this.name,
    required this.initials,
    required this.gradIndex,
    required this.online,
    required this.listing,
    required this.preview,
    required this.time,
    required this.unread,
  });
}
