import 'package:cure_app/features/map/data/datasources/remote_datasources/map_remote_datasource.dart';
import 'package:cure_app/features/map/data/repositories/map_repositories_impl.dart';
import 'package:cure_app/features/map/domain/repositories/map_repository.dart';
import 'package:cure_app/features/map/domain/usecases/doctor_sort_usecase.dart';
import 'package:cure_app/features/map/domain/usecases/get_all_doctors_by_location_usecase.dart';
import 'package:cure_app/features/map/presentation/cubit/map_cubit.dart';
import 'package:cure_app/core/di/injection_container.dart';

void setupMapLocator() {
  sl.registerLazySingleton<MapRepository>(
    () => MapRepositoriesImpl(sl(), sl()),
  );

  sl.registerLazySingleton<MapRemoteDatasource>(
    () => MapRemoteDatasourceImpl(sl()),
  );

  sl.registerLazySingleton(() => DoctorSortUsecase(sl()));
  sl.registerLazySingleton(() => GetAllDoctorsByLocationUsecase(sl()));

  sl.registerFactory(() => MapCubit(sl(), sl(), sl()));
}
