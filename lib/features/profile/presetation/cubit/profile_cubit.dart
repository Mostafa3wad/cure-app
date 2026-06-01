import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/core/error/exceptions.dart';
import 'package:cure_app/core/helpers/app_local_storage_helper.dart';
import 'package:cure_app/core/network/api_response.dart';
import 'package:cure_app/features/profile/data/mappers/profile_mapper.dart';
import 'package:cure_app/features/profile/data/models/response/faqs_response/faqs_response_model.dart';
import 'package:cure_app/features/profile/data/models/response/policy_response/get_policy_response_model.dart';
import 'package:cure_app/features/profile/domain/entities/faqs_entity.dart';
import 'package:cure_app/features/profile/domain/entities/policy_entity.dart';
import 'package:cure_app/features/profile/domain/entities/profile_entity.dart';
import 'package:cure_app/features/profile/domain/usecases/get_faqs_usecase.dart';
import 'package:cure_app/features/profile/domain/usecases/get_notifications_settings_usecase.dart';
import 'package:cure_app/features/profile/domain/usecases/get_policy_usecase.dart';
import 'package:cure_app/features/profile/domain/usecases/notifications_toggle_usecase.dart';
import 'package:cure_app/features/profile/domain/usecases/update_profile_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileInitial()) {
    userData = _localStorageService.getCachedUser()?.toEntity();
  }

  final LocalStorageService _localStorageService = sl<LocalStorageService>();
  final UpdateProfileUsecase _profileUsecase = sl<UpdateProfileUsecase>();
  final GetNotificationsSettingsUsecase _getNotificationsSettingsUsecase =
      sl<GetNotificationsSettingsUsecase>();
  final NotificationsToggleUsecase _notificationsToggleUsecase =
      sl<NotificationsToggleUsecase>();
  final GetPolicyUsecase _getPolicyUsecase = sl<GetPolicyUsecase>();
  final GetFaqsUsecase _getFaqsUsecase = sl<GetFaqsUsecase>();

  ProfileEntity? userData;
  bool? receiveNotifications;

  Future<void> updateProfile({
    required ProfileEntity userProfile,
    String? imgPath,
  }) async {
    final state = ProfileUpdateState(isLoading: true);
    ProfileEntity updatedProfile = userProfile;
    updatedProfile.latitude = userData!.latitude;
    updatedProfile.longitude = userData!.longitude;
    emit(state.copyWith(isLoading: true));
    try {
      final response = await _profileUsecase(
        name: updatedProfile.name,
        email: updatedProfile.email,
        phoneNumber: updatedProfile.phoneNumber,
        birthDate: updatedProfile.birthDate.toIso8601String(),
        address: updatedProfile.address,
        latitude: updatedProfile.latitude,
        longitude: updatedProfile.longitude,
        imgPath: imgPath,
      );
      userData = response.data!.toEntity();
      _localStorageService.cacheUser(response.data!.toModel());
      emit(state.copyWith(isLoading: false, successMessage: response.message));
    } on ServerException catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    } on NoInternetException catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> getNotificationsSettings() async {
    final state = GetNotificationsSettingsState(isLoading: true);
    emit(state.copyWith(isLoading: true));
    try {
      final ApiResponse<bool> response =
          await _getNotificationsSettingsUsecase();
      receiveNotifications = response.data;
      emit(state.copyWith(isLoading: false, successMessage: response.message));
    } on ServerException catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    } on NoInternetException catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> toggleNotifications() async {
    final state = ToggleNotificationsState(isLoading: true);
    emit(state.copyWith(isLoading: true));
    try {
      final ApiResponse<bool> response = await _notificationsToggleUsecase();
      receiveNotifications = response.data;
      emit(state.copyWith(isLoading: false, successMessage: response.message));
    } on ServerException catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    } on NoInternetException catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> getPolicy() async {
    final state = GetPolicyState(isLoading: true);
    emit(state.copyWith(isLoading: true));
    try {
      final ApiResponse<GetPolicyResponseModel> response =
          await _getPolicyUsecase();
      emit(state.copyWith(isLoading: false, data: response.data?.toEntity()));
    } on ServerException catch (e) {
      if (e.message.contains('No policies found')) {
        emit(state.copyWith(isLoading: false, data: []));
      } else {
        emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
      }
    } on NoInternetException catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> getFaqs() async {
    final state = GetFaqsState(isLoading: true);
    emit(state.copyWith(isLoading: true));
    try {
      final ApiResponse<FaqsResponseModel> response = await _getFaqsUsecase();
      emit(state.copyWith(isLoading: false, data: response.data?.toEntity()));
    } on ServerException catch (e) {
      if (e.message.contains('No FAQs found')) {
        emit(state.copyWith(isLoading: false, data: []));
      } else {
        emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
      }
    } on NoInternetException catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }
}
