import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/core/error/exceptions.dart';
import 'package:cure_app/core/network/api_endpoints.dart';
import 'package:cure_app/core/network/api_response.dart';
import 'package:cure_app/core/network/dio_service.dart';
import 'package:cure_app/features/notifications/data/model/response/get_notification_response_model.dart';
import 'package:cure_app/features/notifications/data/model/response/notification_response_model.dart';
import 'package:dio/dio.dart';

class NotificationsRemoteDatasource {
  final DioService _dioService = sl<DioService>();

  Future<ApiResponse<T>> _safeApiCall<T>(
    Future<Response> Function() apiCall,
    T Function(dynamic json) converter,
  ) async {
    try {
      final response = await apiCall();
      if (response.statusCode! >= 400) {
        final String errorMessage =
            response.data['message'] ?? 'An unknown server error occurred.';
        throw ServerException(errorMessage);
      }
      return ApiResponse.fromJson(
        response.data,
        converter,
        response.statusCode,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.message!.contains('No internet connection')) {
        throw const NoInternetException('No internet connection');
      }

      if (e.response != null && e.response!.data != null) {
        final String errorMessage =
            e.response!.data['message'] ?? 'Internal Server Error.';
        throw ServerException(errorMessage);
      }

      throw const ServerException('Failed to connect to the server.');
    } catch (e) {
      if (e.toString().contains('No internet connection')) {
        throw const NoInternetException('No internet connection');
      }
      rethrow;
    }
  }

  Future<ApiResponse<GetNotificationResponseModel>> getNotifications() async =>
      _safeApiCall(
        () => _dioService.get(ApiEndpoints.getNotifications, useToken: true),
        (json) => GetNotificationResponseModel.fromJson(json),
      );

  Future<ApiResponse<NotificationResponseModel>> markNotificationsAsRead(
    int notificationId,
  ) async => _safeApiCall(
    () => _dioService.put(
      ApiEndpoints.markNotificationAsRead + notificationId.toString(),
      useToken: true,
    ),
    (json) => NotificationResponseModel.fromJson(json),
  );
}
