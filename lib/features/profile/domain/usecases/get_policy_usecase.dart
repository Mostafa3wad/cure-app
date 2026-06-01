import 'package:cure_app/core/network/api_response.dart';
import 'package:cure_app/features/profile/data/models/response/policy_response/get_policy_response_model.dart';
import 'package:cure_app/features/profile/domain/repositories/profile_repository.dart';

class GetPolicyUsecase {
  final ProfileRepository _profileRepository;

  GetPolicyUsecase(this._profileRepository);

  Future<ApiResponse<GetPolicyResponseModel>> call() =>
      _profileRepository.getPolicy();
}
