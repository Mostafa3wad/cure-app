import 'package:cure_app/core/network/api_response.dart';
import 'package:cure_app/features/profile/data/models/response/update_profile_response_model.dart';
import 'package:cure_app/features/profile/domain/repositories/profile_repository.dart';

//ProfileRepository
class UpdateProfileUsecase {
  final ProfileRepository _profileRepository;

  UpdateProfileUsecase(this._profileRepository);

  Future<ApiResponse<UpdateProfileResponseModel>> call({
    required String name,
    required String email,
    required String phoneNumber,
    required String birthDate,
    String? imgPath,
    String? address,
    double? latitude,
    double? longitude,
  }) => _profileRepository.updateProfile(
    name: name,
    email: email,
    phoneNumber: phoneNumber,
    birthDate: birthDate,
    imgPath: imgPath,
    address: address,
    latitude: latitude,
    longitude: longitude,
  );
}
