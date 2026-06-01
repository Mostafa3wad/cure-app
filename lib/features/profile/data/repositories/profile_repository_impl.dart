import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/core/network/api_response.dart';
import 'package:cure_app/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:cure_app/features/profile/data/models/response/faqs_response/faqs_response_model.dart';
import 'package:cure_app/features/profile/data/models/response/policy_response/get_policy_response_model.dart';
import 'package:cure_app/features/profile/data/models/response/update_profile_response_model.dart';
import 'package:cure_app/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDatasource _remoteDataSource =
      sl<ProfileRemoteDatasource>();

  @override
  Future<ApiResponse<UpdateProfileResponseModel>> updateProfile({
    required String name,
    required String email,
    required String phoneNumber,
    required String birthDate,
    String? imgPath,
    String? address,
    double? latitude,
    double? longitude,
  }) => _remoteDataSource.updateProfile(
    name,
    email,
    phoneNumber,
    birthDate,
    imgPath,
    address,
    latitude,
    longitude,
  );

  @override
  Future<ApiResponse<bool>> notificationsToggle() =>
      _remoteDataSource.notificationsToggle();

  @override
  Future<ApiResponse<bool>> getNotificationsSettings() =>
      _remoteDataSource.getNotificationsSettings();

  @override
  Future<ApiResponse<GetPolicyResponseModel>> getPolicy() =>
      _remoteDataSource.getPolicy();
  @override
  Future<ApiResponse<FaqsResponseModel>> getFAQs() =>
      _remoteDataSource.getFAQs();
}
