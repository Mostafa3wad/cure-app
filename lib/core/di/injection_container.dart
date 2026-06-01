import 'package:cure_app/features/Favorite/favorite_locator.dart';
import 'package:cure_app/features/Favorite/presentation/view%20model/Favorite%20Cubit/favorite_cubit.dart';
import 'package:cure_app/features/notifications/notifications_locator.dart';
import 'package:cure_app/features/chat/chat_locator.dart';
import 'package:cure_app/features/payment/payment_locator.dart';
import 'package:cure_app/features/profile/profile_locator.dart';
import 'package:cure_app/features/search/search_locator.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:cure_app/core/network/dio_service.dart';
import 'package:cure_app/core/helpers/app_local_storage_helper.dart';
import 'package:cure_app/core/network/network_info.dart';
import 'package:cure_app/features/auth/auth_locator.dart';
import 'package:cure_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:cure_app/features/map/map_locator.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // =============== Core ===============
  sl.registerLazySingleton<LocalStorageService>(() => LocalStorageService());
  sl.registerLazySingleton<AuthCubit>(() => AuthCubit());

  sl.registerLazySingleton<Dio>(() => Dio());
  sl.registerLazySingleton<DioService>(() => DioService(isProd: false));

  sl.registerLazySingleton<InternetConnectionChecker>(
    () => InternetConnectionChecker.createInstance(),
  );
  sl.registerLazySingleton<NetworkInfo>(
    () => NetworkInfo(sl<InternetConnectionChecker>()),
  );

  sl.registerFactory(() => FavoriteCubit(sl(), sl()));

  // Features
  // =============== Map ===============
  setupMapLocator();

  // ============== Chat ===============
  setupChatLocator();

  // ============= Payment =============
  paymentSetup();

  // ============== Auth ===============
  initAuth(sl);

  initSearch(sl);

  // =============== Profile ===============
  profileInit(sl);

  initFavorite(sl);

  // =============== Notifications ===============
  notificationsInit(sl);
}
