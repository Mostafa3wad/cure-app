import 'package:cure_app/core/network/api_response.dart';

import '../repositories/auth_repository.dart';

class ResendOtpUsecase {
  final AuthRepository repository;

  ResendOtpUsecase(this.repository);

  Future<ApiResponse> call(String phoneNumber) =>
      repository.resendOtp(phoneNumber);
}
