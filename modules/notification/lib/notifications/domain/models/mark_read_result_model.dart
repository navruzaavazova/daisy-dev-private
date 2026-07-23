class MarkReadResultModel {
  const MarkReadResultModel({
    required this.id,
    required this.isRead,
    required this.unreadCount,
    this.readAt,
  });

  final String id;
  final bool isRead;
  final DateTime? readAt;
  final int unreadCount;
}
