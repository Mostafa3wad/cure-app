import 'package:cure_app/core/network/api_response.dart';
import 'package:cure_app/features/profile/data/models/response/faqs_response/faqs_response_model.dart';
import 'package:cure_app/features/profile/domain/repositories/profile_repository.dart';

class GetFaqsUsecase {
  final ProfileRepository _profileRepository;

  GetFaqsUsecase(this._profileRepository);

  Future<ApiResponse<FaqsResponseModel>> call() => _profileRepository.getFAQs();
}
