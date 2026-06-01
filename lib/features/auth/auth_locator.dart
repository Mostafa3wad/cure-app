import 'package:cure_app/features/auth/domain/usecases/get_profile_usecase.dart';
import 'package:cure_app/features/auth/domain/usecases/google_sign_in_usecase.dart';
import 'package:cure_app/features/auth/domain/usecases/logout_usecase.dart';
import 'package:cure_app/features/auth/domain/usecases/refresh_token_usecase.dart';
import 'package:cure_app/features/auth/domain/usecases/register_usecase.dart';
import 'package:cure_app/features/auth/domain/usecases/resend_otp_usecase.dart';
import 'package:cure_app/features/auth/domain/usecases/verify_login_usecase.dart';
import 'package:cure_app/features/auth/domain/usecases/verify_register_usecase.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'data/datasources/auth_remote_datasource.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'domain/repositories/auth_repository.dart';
import 'domain/usecases/login_usecase.dart';

void initAuth(GetIt sl) {
  sl.registerLazySingleton<AuthRemoteDataSource>(() => AuthRemoteDataSource());

  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl());

  sl.registerLazySingleton<GoogleSignIn>(
    () => GoogleSignIn(
      scopes: ['openid', 'email', 'profile'],
      serverClientId: dotenv.env['GOOGLE_WEB_CLIENT_ID'],
    ),
  );

  sl.registerFactory(() => LoginUseCase(sl()));

  sl.registerFactory(() => VerifyLoginUsecase(sl()));

  sl.registerFactory(() => RegisterUseCase(sl()));

  sl.registerFactory(() => VerifyRegisterUsecase(sl()));

  sl.registerFactory(() => LogoutUsecase(sl()));

  sl.registerFactory(() => RefreshTokenUsecase(sl()));

  sl.registerFactory(() => ResendOtpUsecase(sl()));

  sl.registerFactory(() => GetProfileUsecase(sl()));

  sl.registerFactory(() => GoogleSignInUsecase(sl()));
}
