import 'package:cure_app/core/network/api_response.dart';
import 'package:cure_app/features/auth/data/models/response/get_profile_response_model.dart';
import 'package:cure_app/features/auth/domain/repositories/auth_repository.dart';

class GetProfileUsecase {
  final AuthRepository authRepository;
  GetProfileUsecase(this.authRepository);

  Future<ApiResponse<GetProfileResponseModel>> call() =>
      authRepository.getProfile();
}
