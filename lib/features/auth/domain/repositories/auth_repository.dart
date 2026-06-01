import 'package:cure_app/core/network/api_response.dart';
import 'package:cure_app/features/auth/data/models/response/get_profile_response_model.dart';
import 'package:cure_app/features/auth/data/models/response/verify_response_model.dart';

/// Authentication repository contract
abstract class AuthRepository {
  Future<ApiResponse> login(String phoneNumber);

  Future<ApiResponse> register(String email, String name, String phoneNumber);

  Future<ApiResponse<VerifyResponseModel>> verifyLogin(
    String phoneNumber,
    String otp,
  );

  Future<ApiResponse<VerifyResponseModel>> verifyRegister(
    String phoneNumber,
    String otp,
  );

  Future<ApiResponse> resendOtp(String phoneNumber);

  Future<ApiResponse<VerifyResponseModel>> refreshToken(String refreshToken);

  Future<ApiResponse> logout(String refreshToken);

  Future<ApiResponse<GetProfileResponseModel>> getProfile();

  Future<ApiResponse> signInWithGoogle();
}
