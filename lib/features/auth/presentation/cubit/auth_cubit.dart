import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/core/error/exceptions.dart';
import 'package:cure_app/core/helpers/app_local_storage_helper.dart';
import 'package:cure_app/features/auth/data/mappers/user_mapper.dart';
import 'package:cure_app/features/auth/domain/usecases/get_profile_usecase.dart';
import 'package:cure_app/features/auth/domain/usecases/google_sign_in_usecase.dart';
import 'package:cure_app/features/auth/domain/usecases/login_usecase.dart';
import 'package:cure_app/features/auth/domain/usecases/logout_usecase.dart';
import 'package:cure_app/features/auth/domain/usecases/refresh_token_usecase.dart';
import 'package:cure_app/features/auth/domain/usecases/register_usecase.dart';
import 'package:cure_app/features/auth/domain/usecases/resend_otp_usecase.dart';
import 'package:cure_app/features/auth/domain/usecases/verify_login_usecase.dart';
import 'package:cure_app/features/auth/domain/usecases/verify_register_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  final LoginUseCase _loginUseCase = sl<LoginUseCase>();
  final RegisterUseCase _registerUseCase = sl<RegisterUseCase>();
  final VerifyLoginUsecase _verifyLoginUsecase = sl<VerifyLoginUsecase>();
  final VerifyRegisterUsecase _verifyRegisterUsecase =
      sl<VerifyRegisterUsecase>();
  final LogoutUsecase _logoutUsecase = sl<LogoutUsecase>();
  final RefreshTokenUsecase _refreshTokenUsecase = sl<RefreshTokenUsecase>();
  final ResendOtpUsecase _resendOtpUsecase = sl<ResendOtpUsecase>();
  final GetProfileUsecase _getProfileUsecase = sl<GetProfileUsecase>();
  final LocalStorageService _localStorageService = sl<LocalStorageService>();
  final GoogleSignInUsecase _googleSignInUsecase = sl<GoogleSignInUsecase>();

  Future<void> login(String phoneNumber) async {
    emit(AuthLoading());
    try {
      final response = await _loginUseCase(phoneNumber);
      emit(AuthSuccess(response.message, response.data));
    } on ServerException catch (e) {
      if (e.message.contains('not verified')) {
        emit(VerifyRegisterRequired());
      } else {
        emit(AuthError(message: e.message));
      }
    } on NoInternetException catch (e) {
      emit(AuthError(message: e.message));
    } catch (e) {
      emit(AuthError(message: 'An unexpected error occurred: ${e.toString()}'));
    }
  }

  Future<void> getProfile() async {
    try {
      final response = await _getProfileUsecase();
      _localStorageService.deleteCachedUser();
      _localStorageService.cacheUser(response.data!.toModel());
      emit(GetProfileDataSuccess(response.message, response.data));
    } on ServerException catch (e) {
      emit(AuthError(message: e.message));
    } on NoInternetException catch (e) {
      emit(AuthError(message: e.message));
    } catch (e) {
      emit(AuthError(message: 'An unexpected error occurred: ${e.toString()}'));
    }
  }

  Future<void> register(String name, String email, String phoneNumber) async {
    emit(AuthLoading());
    try {
      final response = await _registerUseCase(name, email, phoneNumber);
      emit(AuthSuccess(response.message, response.data));
    } on ServerException catch (e) {
      emit(AuthError(message: e.message));
    } on NoInternetException catch (e) {
      emit(AuthError(message: e.message));
    } catch (e) {
      emit(AuthError(message: 'An unexpected error occurred: ${e.toString()}'));
    }
  }

  Future<void> logout() async {
    emit(AuthLoading());
    try {
      final refreshToken = await _localStorageService.getRefreshToken();
      final response = await _logoutUsecase(refreshToken ?? '');
      _localStorageService.clearAll();
      emit(AuthSuccess(response.message, response.data));
    } on ServerException catch (e) {
      emit(AuthError(message: e.message));
    } on NoInternetException catch (e) {
      emit(AuthError(message: e.message));
    } catch (e) {
      emit(AuthError(message: 'An unexpected error occurred: ${e.toString()}'));
    }
  }

  Future<bool> refreshToken() async {
    final refreshToken = await _localStorageService.getRefreshToken();
    try {
      final response = await _refreshTokenUsecase(refreshToken!);
      _localStorageService.deleteTokens();
      _localStorageService.cacheTokens(
        accessToken: response.data!.accessToken,
        refreshToken: response.data!.refreshToken,
      );
      return true;
    } on ServerException catch (e) {
      emit(AuthError(message: e.message));
      return false;
    } on NoInternetException catch (e) {
      emit(AuthError(message: e.message));
      return false;
    } catch (e) {
      emit(AuthError(message: 'An unexpected error occurred: ${e.toString()}'));
      return false;
    }
  }

  Future<void> resendOtp(String phoneNumber) async {
    emit(AuthLoading());
    try {
      await _resendOtpUsecase(phoneNumber);
      emit(OtpResent());
    } on ServerException catch (e) {
      emit(AuthError(message: e.message));
    } on NoInternetException catch (e) {
      emit(AuthError(message: e.message));
    } catch (e) {
      emit(AuthError(message: 'An unexpected error occurred: ${e.toString()}'));
    }
  }

  Future<void> verifyLogin(String phoneNumber, String otp) async {
    emit(VerifyLoading());
    try {
      final response = await _verifyLoginUsecase(phoneNumber, otp);
      _localStorageService.cacheTokens(
        accessToken: response.data!.accessToken,
        refreshToken: response.data!.refreshToken,
      );
      await getProfile();
    } on ServerException catch (e) {
      if (e.message.contains('OTP expired')) {
        emit(OtpExpired(message: e.message));
      } else {
        emit(AuthError(message: e.message));
      }
    } on NoInternetException catch (e) {
      emit(AuthError(message: e.message));
    } catch (e) {
      emit(AuthError(message: 'An unexpected error occurred: ${e.toString()}'));
    }
  }

  Future<void> verifyRegister(String phoneNumber, String otp) async {
    emit(VerifyLoading());
    try {
      final response = await _verifyRegisterUsecase(phoneNumber, otp);
      _localStorageService.cacheTokens(
        accessToken: response.data!.accessToken,
        refreshToken: response.data!.refreshToken,
      );
      await getProfile();
    } on ServerException catch (e) {
      if (e.message.contains('OTP expired')) {
        emit(OtpExpired(message: e.message));
      } else {
        emit(AuthError(message: e.message));
      }
    } on NoInternetException catch (e) {
      emit(AuthError(message: e.message));
    } catch (e) {
      emit(AuthError(message: 'An unexpected error occurred: ${e.toString()}'));
    }
  }

  Future<void> signInWithGoogle() async {
    emit(AuthLoading());
    try {
      final response = await _googleSignInUsecase();
      _localStorageService.cacheTokens(
        accessToken: response.data!.accessToken,
        refreshToken: response.data!.refreshToken,
      );
      await getProfile();
    } on ServerException catch (e) {
      emit(AuthError(message: e.message));
    } on NoInternetException catch (e) {
      emit(AuthError(message: e.message));
    } catch (e) {
      emit(AuthError(message: 'An unexpected error occurred: ${e.toString()}'));
    }
  }
}
