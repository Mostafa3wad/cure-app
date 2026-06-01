import 'package:cure_app/features/notifications/data/datasource/notifications_remote_datasource.dart';
import 'package:cure_app/features/notifications/data/repository/notifications_repository_impl.dart';
import 'package:cure_app/features/notifications/domain/repositories/notifications_repository.dart';
import 'package:cure_app/features/notifications/domain/usecases/get_notifications_usecase.dart';
import 'package:cure_app/features/notifications/domain/usecases/mark_notification_asread_usecase.dart';
import 'package:cure_app/features/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:get_it/get_it.dart';

void notificationsInit(GetIt sl) {
  //======================Datasource======================//
  sl.registerLazySingleton<NotificationsRemoteDatasource>(
    () => NotificationsRemoteDatasource(),
  );

  //======================Repository======================//
  sl.registerLazySingleton<NotificationsRepository>(
    () => NotificationsRepositoryImpl(),
  );

  //======================Usecases======================//
  sl.registerLazySingleton<GetNotificationsUsecase>(
    () => GetNotificationsUsecase(sl()),
  );

  sl.registerLazySingleton<MarkNotificationAsreadUsecase>(
    () => MarkNotificationAsreadUsecase(sl()),
  );

  //======================Cubit======================//
  sl.registerFactory(() => NotificationsCubit(sl(), sl()));
}
