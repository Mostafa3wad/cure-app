import 'package:cure_app/core/network/api_response.dart';
import 'package:cure_app/features/auth/data/models/response/verify_response_model.dart';

import '../repositories/auth_repository.dart';

class RefreshTokenUsecase {
  final AuthRepository repository;

  RefreshTokenUsecase(this.repository);

  Future<ApiResponse<VerifyResponseModel>> call(String refreshToken) =>
      repository.refreshToken(refreshToken);
}
