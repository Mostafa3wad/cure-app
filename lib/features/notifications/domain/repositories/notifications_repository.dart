import 'package:cure_app/core/network/api_response.dart';
import 'package:cure_app/features/notifications/data/model/response/get_notification_response_model.dart';
import 'package:cure_app/features/notifications/data/model/response/notification_response_model.dart';

abstract class NotificationsRepository {
  Future<ApiResponse<GetNotificationResponseModel>> getNotifications();

  Future<ApiResponse<NotificationResponseModel>> markNotificationsAsRead(
    int notificationId,
  );
}
