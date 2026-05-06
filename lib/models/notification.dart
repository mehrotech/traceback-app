class NotificationItem {
  final String title;
  final String body;
  final String time;
  final String iconCode;
  final int bgGradIndex;
  final bool unread;

  NotificationItem({
    required this.title,
    required this.body,
    required this.time,
    required this.iconCode,
    required this.bgGradIndex,
    required this.unread,
  });
}
