import 'package:cure_app/core/network/dio_service.dart';
import 'package:cure_app/features/search/data/repo_impl/search_repo_impl.dart';
import 'package:cure_app/features/search/domain/repositories/search_repository.dart';
import 'package:cure_app/features/search/domain/use%20case/get_history_use_case.dart';
import 'package:cure_app/features/search/domain/use%20case/search_use_case.dart';
import 'package:cure_app/features/search/presentation/view%20model/Search%20Cubit/search_cubit.dart';
import 'package:get_it/get_it.dart';

void initSearch(GetIt sl) {
  sl.registerLazySingleton<SearchRepository>(
    () => SearchRepoImpl(dioService: sl<DioService>()),
  );
  sl.registerLazySingleton<SearchUseCase>(
    () => SearchUseCase(searchRepository: sl<SearchRepository>()),
  );
  sl.registerLazySingleton<GetHistoryUseCase>(
    () => GetHistoryUseCase(searchRepository: sl<SearchRepository>()),
  );

  sl.registerFactory<SearchCubit>(
    () => SearchCubit(
      SearchUseCase(searchRepository: SearchRepoImpl(dioService: DioService())),
      GetHistoryUseCase(
        searchRepository: SearchRepoImpl(dioService: DioService()),
      ),
    ),
  );
}
