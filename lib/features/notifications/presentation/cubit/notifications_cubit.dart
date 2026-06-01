import 'package:cure_app/core/error/exceptions.dart';
import 'package:cure_app/core/network/api_response.dart';
import 'package:cure_app/features/notifications/data/mapper/notifications_mapper.dart';
import 'package:cure_app/features/notifications/data/model/response/get_notification_response_model.dart';
import 'package:cure_app/features/notifications/domain/entities/notification_entity.dart';
import 'package:cure_app/features/notifications/domain/usecases/get_notifications_usecase.dart';
import 'package:cure_app/features/notifications/domain/usecases/mark_notification_asread_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'notifications_state.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit(
    this._getNotificationsUsecase,
    this._markNotificationAsreadUsecase,
  ) : super(NotificationsInitial());

  final GetNotificationsUsecase _getNotificationsUsecase;
  final MarkNotificationAsreadUsecase _markNotificationAsreadUsecase;

  Future<void> getNotifications() async {
    final state = GetNotificationsState(isLoading: true);
    emit(state);
    try {
      final ApiResponse<GetNotificationResponseModel> response =
          await _getNotificationsUsecase();
      emit(
        state.copyWith(
          isLoading: false,
          notifications: response.data!.toDomain(),
        ),
      );
    } on ServerException catch (e) {
      if (e.message.contains('No notifications found')) {
        emit(state.copyWith(isLoading: false, notifications: []));
      } else {
        emit(state.copyWith(isLoading: false, errormessage: e.message));
      }
    } on NoInternetException catch (e) {
      emit(state.copyWith(isLoading: false, errormessage: e.message));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errormessage: e.toString()));
    }
  }

  Future<void> markNotificationAsread(int notificationId) async {
    final state = MarkNotificationAsReadState(isLoading: true);
    emit(state);
    try {
      // final ApiResponse<NotificationResponseModel> response = await _markNotificationAsreadUsecase(
      //   notificationId,
      // );
      await _markNotificationAsreadUsecase(notificationId);
      emit(state.copyWith(isLoading: false));
    } on ServerException catch (e) {
      emit(state.copyWith(isLoading: false, errormessage: e.message));
    } on NoInternetException catch (e) {
      emit(state.copyWith(isLoading: false, errormessage: e.message));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errormessage: e.toString()));
    }
  }
}
