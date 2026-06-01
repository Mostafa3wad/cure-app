import 'package:cure_app/features/payment/data/datasources/remote/payment_remote_datasoures.dart';
import 'package:cure_app/features/payment/data/repositories/payment_repository_impl.dart';
import 'package:cure_app/features/payment/domain/repositories/payment_repo.dart';
import 'package:cure_app/features/payment/domain/usecase/add_card_usecase.dart';
import 'package:cure_app/features/payment/domain/usecase/delete_card_usecase.dart';
import 'package:cure_app/features/payment/domain/usecase/get_cards_usecase.dart';
import 'package:cure_app/features/payment/presentation/cubit/payment_cubit.dart';

import '../../core/di/injection_container.dart';

void paymentSetup() {
  sl.registerLazySingleton<PaymentRepo>(
    () => PaymentRepositoryImpl(sl(), sl()),
  );

  sl.registerLazySingleton(() => PaymentRemoteDatasoures(sl()));

  sl.registerLazySingleton(() => AddCardUsecase(sl()));
  sl.registerLazySingleton(() => DeleteCardUsecase(sl()));
  sl.registerLazySingleton(() => GetCardsUsecase(sl()));

  sl.registerFactory(() => PaymentCubit(sl(), sl(), sl()));
}
