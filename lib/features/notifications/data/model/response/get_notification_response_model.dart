import 'package:cure_app/features/notifications/data/model/response/notification_response_model.dart';

class GetNotificationResponseModel {
  List<NotificationResponseModel> notifications;

  GetNotificationResponseModel({required this.notifications});

  factory GetNotificationResponseModel.fromJson(List<dynamic> json) {
    return GetNotificationResponseModel(
      notifications: json
          .map((e) => NotificationResponseModel.fromJson(e))
          .toList(),
    );
  }
}
