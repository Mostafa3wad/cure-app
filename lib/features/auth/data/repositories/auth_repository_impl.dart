import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/core/network/api_response.dart';
import 'package:cure_app/features/auth/data/models/response/get_profile_response_model.dart';
import 'package:cure_app/features/auth/data/models/response/verify_response_model.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource = sl<AuthRemoteDataSource>();

  @override
  Future<ApiResponse> login(String phoneNumber) =>
      remoteDataSource.login(phoneNumber);

  @override
  Future<ApiResponse> register(String name, String email, String phoneNumber) =>
      remoteDataSource.register(name, email, phoneNumber);

  @override
  Future<ApiResponse> logout(String refreshToken) =>
      remoteDataSource.logout(refreshToken);

  @override
  Future<ApiResponse<VerifyResponseModel>> refreshToken(String refreshToken) =>
      remoteDataSource.refreshToken(refreshToken);

  @override
  Future<ApiResponse> resendOtp(String phoneNumber) =>
      remoteDataSource.resendOtp(phoneNumber);

  @override
  Future<ApiResponse<VerifyResponseModel>> verifyLogin(
    String phoneNumber,
    String otp,
  ) => remoteDataSource.verifyLogin(phoneNumber, otp);

  @override
  Future<ApiResponse<VerifyResponseModel>> verifyRegister(
    String phoneNumber,
    String otp,
  ) => remoteDataSource.verifyRegister(phoneNumber, otp);

  @override
  Future<ApiResponse<GetProfileResponseModel>> getProfile() =>
      remoteDataSource.getProfile();

  @override
  Future<ApiResponse> signInWithGoogle() => remoteDataSource.signInWithGoogle();
}
