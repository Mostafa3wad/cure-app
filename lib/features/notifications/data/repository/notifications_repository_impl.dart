import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/core/network/api_response.dart';
import 'package:cure_app/features/notifications/data/datasource/notifications_remote_datasource.dart';
import 'package:cure_app/features/notifications/data/model/response/get_notification_response_model.dart';
import 'package:cure_app/features/notifications/data/model/response/notification_response_model.dart';
import 'package:cure_app/features/notifications/domain/repositories/notifications_repository.dart';

class NotificationsRepositoryImpl implements NotificationsRepository {
  final NotificationsRemoteDatasource _notificationsRemoteDatasource =
      sl<NotificationsRemoteDatasource>();
  @override
  Future<ApiResponse<GetNotificationResponseModel>> getNotifications() =>
      _notificationsRemoteDatasource.getNotifications();

  @override
  Future<ApiResponse<NotificationResponseModel>> markNotificationsAsRead(
    int notificationId,
  ) => _notificationsRemoteDatasource.markNotificationsAsRead(notificationId);
}
