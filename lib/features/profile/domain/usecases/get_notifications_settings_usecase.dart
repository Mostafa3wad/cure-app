import 'package:cure_app/core/network/api_response.dart';
import 'package:cure_app/features/profile/domain/repositories/profile_repository.dart';

class GetNotificationsSettingsUsecase {
  final ProfileRepository _profileRepository;

  GetNotificationsSettingsUsecase(this._profileRepository);

  Future<ApiResponse<bool>> call() =>
      _profileRepository.getNotificationsSettings();
}
