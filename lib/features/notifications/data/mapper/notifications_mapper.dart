import 'package:cure_app/features/notifications/data/model/response/get_notification_response_model.dart';
import 'package:cure_app/features/notifications/data/model/response/notification_response_model.dart';
import 'package:cure_app/features/notifications/domain/entities/notification_entity.dart';

extension NotificationsListMapper on GetNotificationResponseModel {
  List<NotificationEntity> toDomain() =>
      notifications.map((notification) => notification.toDomain()).toList();
}

extension NotificationMapper on NotificationResponseModel {
  NotificationEntity toDomain() => NotificationEntity(
    id: id,
    applicationUserId: applicationUserId,
    content: content,
    isRead: isRead,
    createdAt: createdAt,
    types: types,
  );
}
