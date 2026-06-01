import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/core/error/exceptions.dart';
import 'package:cure_app/core/network/api_response.dart';
import 'package:cure_app/core/network/dio_service.dart';
import 'package:cure_app/core/network/api_endpoints.dart';
import 'package:cure_app/features/auth/data/models/request/auth_request_model.dart';
import 'package:cure_app/features/auth/data/models/response/get_profile_response_model.dart';
import 'package:cure_app/features/auth/data/models/response/verify_response_model.dart';
import 'package:dio/dio.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthRemoteDataSource {
  final DioService dioService = sl<DioService>();
  final GoogleSignIn googleSign = sl<GoogleSignIn>();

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

  Future<ApiResponse> login(String phoneNumber) async {
    return _safeApiCall(
      () => dioService.post(
        ApiEndpoints.login,
        useToken: false,
        data: AuthRequestModel(phoneNumber: phoneNumber).toJson(),
      ),
      (_) => null,
    );
  }

  Future<ApiResponse<VerifyResponseModel>> verifyLogin(
    String phoneNumber,
    String otp,
  ) async {
    return _safeApiCall(
      () => dioService.post(
        ApiEndpoints.verifyLogin,
        useToken: false,
        data: AuthRequestModel(phoneNumber: phoneNumber, otp: otp).toJson(),
      ),
      (json) => VerifyResponseModel.fromJson(json),
    );
  }

  Future<ApiResponse> logout(String refreshToken) async {
    return _safeApiCall(
      () => dioService.post(
        ApiEndpoints.logout,
        data: AuthRequestModel(refreshToken: refreshToken).toJson(),
      ),
      (_) => null,
    );
  }

  Future<ApiResponse<VerifyResponseModel>> refreshToken(
    String refreshToken,
  ) async {
    return _safeApiCall(
      () => dioService.post(
        ApiEndpoints.refreshToken,
        data: AuthRequestModel(refreshToken: refreshToken).toJson(),
      ),
      (json) => VerifyResponseModel.fromJson(json),
    );
  }

  Future<ApiResponse> resendOtp(String phoneNumber) async {
    return _safeApiCall(
      () => dioService.post(
        ApiEndpoints.resendOtp,
        useToken: false,
        data: AuthRequestModel(phoneNumber: phoneNumber).toJson(),
      ),
      (_) => null,
    );
  }

  Future<ApiResponse<VerifyResponseModel>> verifyRegister(
    String phoneNumber,
    String otp,
  ) async {
    return _safeApiCall(
      () => dioService.post(
        ApiEndpoints.verifyRegister,
        useToken: false,
        data: AuthRequestModel(phoneNumber: phoneNumber, otp: otp).toJson(),
      ),
      (json) => VerifyResponseModel.fromJson(json),
    );
  }

  Future<ApiResponse> register(
    String name,
    String email,
    String phoneNumber,
  ) async {
    return _safeApiCall(
      () => dioService.post(
        ApiEndpoints.register,
        useToken: false,
        data: AuthRequestModel(
          name: name,
          email: email,
          phoneNumber: phoneNumber,
        ).toJson(),
      ),
      (_) => null,
    );
  }

  Future<ApiResponse<GetProfileResponseModel>> getProfile() async {
    return _safeApiCall(
      () => dioService.get(ApiEndpoints.getProfile),
      (value) => GetProfileResponseModel.fromJson(value),
    );
  }

  Future<ApiResponse<VerifyResponseModel>> signInWithGoogle() async {
    final googleUser = await googleSign.signIn();

    if (googleUser == null) {
      throw Exception("Sign in cancelled by user");
    }
    final googleAuth = await googleUser.authentication;
    final String? idToken = googleAuth.idToken;

    return _safeApiCall(
      () => dioService.post(
        ApiEndpoints.googleLogin,
        data: AuthRequestModel(idToken: idToken).toJson(),
      ),
      (json) => VerifyResponseModel.fromJson(json),
    );
  }
}
