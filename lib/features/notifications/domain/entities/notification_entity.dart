class NotificationEntity {
  int id;
  String content;
  String applicationUserId;
  int types;
  bool isRead;
  DateTime createdAt;
  NotificationEntity({
    required this.id,
    required this.content,
    required this.applicationUserId,
    required this.types,
    required this.isRead,
    required this.createdAt,
  });
}
