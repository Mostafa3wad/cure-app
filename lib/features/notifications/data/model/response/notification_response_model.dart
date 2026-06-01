class NotificationResponseModel {
  final int id;
  final String content;
  final String applicationUserId;
  final int types;
  final bool isRead;
  final DateTime createdAt;

  NotificationResponseModel({
    required this.id,
    required this.content,
    required this.applicationUserId,
    required this.types,
    required this.isRead,
    required this.createdAt,
  });

  factory NotificationResponseModel.fromJson(Map<String, dynamic> json) {
    return NotificationResponseModel(
      id: json['id'] as int,
      content: json['content'] as String,
      applicationUserId: json['applicationUserId'] as String,
      types: json['types'] as int,
      isRead: json['isRead'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}
