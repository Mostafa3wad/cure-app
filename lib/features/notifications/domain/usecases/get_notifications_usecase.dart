import 'package:cure_app/core/network/api_response.dart';
import 'package:cure_app/features/notifications/data/model/response/get_notification_response_model.dart';
import 'package:cure_app/features/notifications/domain/repositories/notifications_repository.dart';

class GetNotificationsUsecase {
  final NotificationsRepository _notificationsRepository;

  GetNotificationsUsecase(this._notificationsRepository);

  Future<ApiResponse<GetNotificationResponseModel>> call() =>
      _notificationsRepository.getNotifications();
}
