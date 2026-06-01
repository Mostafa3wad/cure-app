import 'package:cure_app/core/network/api_response.dart';
import 'package:cure_app/features/profile/data/models/response/faqs_response/faqs_response_model.dart';
import 'package:cure_app/features/profile/data/models/response/policy_response/get_policy_response_model.dart';
import 'package:cure_app/features/profile/data/models/response/update_profile_response_model.dart';

abstract class ProfileRepository {
  Future<ApiResponse<UpdateProfileResponseModel>> updateProfile({
    required String name,
    required String email,
    required String phoneNumber,
    required String birthDate,
    String? imgPath,
    String? address,
    double? latitude,
    double? longitude,
  });

  Future<ApiResponse<bool>> notificationsToggle();

  Future<ApiResponse<bool>> getNotificationsSettings();

  Future<ApiResponse<GetPolicyResponseModel>> getPolicy();

  Future<ApiResponse<FaqsResponseModel>> getFAQs();
}
