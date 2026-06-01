import 'package:cure_app/core/network/dio_service.dart';
import 'package:cure_app/features/Favorite/data/repo_impl/favorite_repo_impl.dart';
import 'package:cure_app/features/Favorite/domain/repositories/favorite_repo.dart';
import 'package:cure_app/features/Favorite/domain/use%20cases/change_favorite_use_case.dart';
import 'package:cure_app/features/Favorite/domain/use%20cases/get_favorite_doctors_use_case.dart';

import 'package:get_it/get_it.dart';

void initFavorite(GetIt sl) {
  sl.registerLazySingleton<FavoriteRepo>(
    () => FavoriteRepoImpl(dioService: sl<DioService>()),
  );
  sl.registerLazySingleton<GetFavoriteDoctorsUseCase>(
    () => GetFavoriteDoctorsUseCase(repo: sl()),
  );
  sl.registerLazySingleton<ChangeFavoriteUseCase>(
    () => ChangeFavoriteUseCase(repo: sl()),
  );
}
