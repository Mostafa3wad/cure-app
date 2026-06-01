part of 'notifications_cubit.dart';

class NotificationsState {}

class NotificationsInitial extends NotificationsState {}

class GetNotificationsState extends NotificationsState {
  final List<NotificationEntity>? notifications;
  bool isLoading;
  String? errormessage;
  GetNotificationsState({
    required this.isLoading,
    this.notifications,
    this.errormessage,
  });

  GetNotificationsState copyWith({
    List<NotificationEntity>? notifications,
    bool? isLoading,
    String? errormessage,
  }) {
    return GetNotificationsState(
      notifications: notifications ?? this.notifications,
      isLoading: isLoading ?? this.isLoading,
      errormessage: errormessage ?? this.errormessage,
    );
  }
}

class MarkNotificationAsReadState extends NotificationsState {
  final bool isLoading;
  final String? errormessage;
  MarkNotificationAsReadState({required this.isLoading, this.errormessage});

  MarkNotificationAsReadState copyWith({
    bool? isLoading,
    String? errormessage,
  }) {
    return MarkNotificationAsReadState(
      isLoading: isLoading ?? this.isLoading,
      errormessage: errormessage ?? this.errormessage,
    );
  }
}
