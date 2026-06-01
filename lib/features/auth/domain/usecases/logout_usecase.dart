import 'package:cure_app/core/network/api_response.dart';

import '../repositories/auth_repository.dart';

class LogoutUsecase {
  final AuthRepository repository;

  LogoutUsecase(this.repository);

  Future<ApiResponse> call(String refreshToken) =>
      repository.logout(refreshToken);
}
