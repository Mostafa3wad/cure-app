import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/core/error/exceptions.dart';
import 'package:cure_app/core/network/api_endpoints.dart';
import 'package:cure_app/core/network/api_response.dart';
import 'package:cure_app/core/network/dio_service.dart';
import 'package:cure_app/features/profile/data/models/request/update_profile_request_model.dart';
import 'package:cure_app/features/profile/data/models/response/faqs_response/faqs_response_model.dart';
import 'package:cure_app/features/profile/data/models/response/policy_response/get_policy_response_model.dart';
import 'package:cure_app/features/profile/data/models/response/update_profile_response_model.dart';
import 'package:dio/dio.dart';

class ProfileRemoteDatasource {
  final DioService dioService = sl<DioService>();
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

  Future<ApiResponse<UpdateProfileResponseModel>> updateProfile(
    String name,
    String email,
    String phoneNumber,
    String birthDate,
    String? imgPath,
    String? address,
    double? latitude,
    double? longitude,
  ) async {
    final formData = await UpdateProfileRequestModel(
      name: name,
      email: email,
      phoneNumber: phoneNumber,
      birthDate: birthDate,
      address: address,
      imgPath: imgPath,
      latitude: latitude,
      longitude: longitude,
    ).toFormData();
    return _safeApiCall(
      () => dioService.put(
        ApiEndpoints.updateProfile,
        useToken: true,
        data: formData,
        options: Options(contentType: 'multipart/form-data'),
      ),
      (json) => UpdateProfileResponseModel.fromJson(json),
    );
  }

  Future<ApiResponse<bool>> getNotificationsSettings() async {
    return _safeApiCall(
      () =>
          dioService.get(ApiEndpoints.getNotificationsSettings, useToken: true),
      (json) => json,
    );
  }

  Future<ApiResponse<bool>> notificationsToggle() async {
    return _safeApiCall(
      () => dioService.put(ApiEndpoints.notificationsToggle, useToken: true),
      (json) => json,
    );
  }

  Future<ApiResponse<FaqsResponseModel>> getFAQs() async {
    return _safeApiCall(
      () => dioService.get(ApiEndpoints.getFAQs, useToken: true),
      (json) => FaqsResponseModel.fromJson(json),
    );
  }

  Future<ApiResponse<GetPolicyResponseModel>> getPolicy() async {
    return _safeApiCall(
      () => dioService.get(ApiEndpoints.getPolicy, useToken: true),
      (json) => GetPolicyResponseModel.fromJson(json),
    );
  }
}
