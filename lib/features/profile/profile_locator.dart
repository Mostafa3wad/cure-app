import 'package:cure_app/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:cure_app/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:cure_app/features/profile/domain/repositories/profile_repository.dart';
import 'package:cure_app/features/profile/domain/usecases/get_faqs_usecase.dart';
import 'package:cure_app/features/profile/domain/usecases/get_notifications_settings_usecase.dart';
import 'package:cure_app/features/profile/domain/usecases/get_policy_usecase.dart';
import 'package:cure_app/features/profile/domain/usecases/notifications_toggle_usecase.dart';
import 'package:cure_app/features/profile/domain/usecases/update_profile_usecase.dart';
import 'package:cure_app/features/profile/presetation/cubit/profile_cubit.dart';
import 'package:get_it/get_it.dart';

void profileInit(GetIt sl) {
  sl.registerLazySingleton<ProfileRemoteDatasource>(
    () => ProfileRemoteDatasource(),
  );

  sl.registerLazySingleton<ProfileRepository>(() => ProfileRepositoryImpl());

  sl.registerFactory(() => ProfileCubit());

  sl.registerFactory(() => UpdateProfileUsecase(sl()));

  sl.registerFactory(() => NotificationsToggleUsecase(sl()));

  sl.registerFactory(() => GetNotificationsSettingsUsecase(sl()));

  sl.registerFactory(() => GetPolicyUsecase(sl()));

  sl.registerFactory(() => GetFaqsUsecase(sl()));
}
