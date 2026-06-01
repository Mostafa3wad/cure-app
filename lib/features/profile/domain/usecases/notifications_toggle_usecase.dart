import 'package:cure_app/core/network/api_response.dart';
import 'package:cure_app/features/profile/domain/repositories/profile_repository.dart';

class NotificationsToggleUsecase {
  final ProfileRepository _profileRepository;
  NotificationsToggleUsecase(this._profileRepository);

  Future<ApiResponse<bool>> call() => _profileRepository.notificationsToggle();
}
