import 'package:cure_app/core/network/api_response.dart';
import 'package:cure_app/features/notifications/data/model/response/notification_response_model.dart';
import 'package:cure_app/features/notifications/domain/repositories/notifications_repository.dart';

class MarkNotificationAsreadUsecase {
  final NotificationsRepository _notificationsRepository;
  MarkNotificationAsreadUsecase(this._notificationsRepository);

  Future<ApiResponse<NotificationResponseModel>> call(int notificationId) =>
      _notificationsRepository.markNotificationsAsRead(notificationId);
}
