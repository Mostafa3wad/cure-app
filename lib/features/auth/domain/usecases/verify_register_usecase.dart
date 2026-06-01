import 'package:cure_app/core/network/api_response.dart';

import '../repositories/auth_repository.dart';

class VerifyRegisterUsecase {
  final AuthRepository repository;

  VerifyRegisterUsecase(this.repository);

  Future<ApiResponse> call(String phoneNumber, String otp) =>
      repository.verifyRegister(phoneNumber, otp);
}
