import 'package:cure_app/core/navigation/app_navigator.dart';
import 'package:cure_app/core/network/dio_service.dart';
import 'package:cure_app/core/routing/app_routes.dart';
import 'package:cure_app/core/theme/app_theme.dart';
import 'package:cure_app/features/booking/data/repo_impl/booking_repo_impl.dart';
import 'package:cure_app/features/booking/domain/use%20cases/cancel_appointment_use_case.dart';
import 'package:cure_app/features/booking/domain/use%20cases/create_booking_use_case.dart';
import 'package:cure_app/features/booking/domain/use%20cases/get_available_slots_use_case.dart';
import 'package:cure_app/features/booking/domain/use%20cases/rescheduled_booking_use_case.dart';
import 'package:cure_app/features/booking/domain/use%20cases/search_booking_use_case.dart';
import 'package:cure_app/features/Doctors/data/repo_impl/doctors_repo_impl.dart';
import 'package:cure_app/features/Doctors/domain/use%20cases/get_all_doctors_in_specialist_use_case.dart';
import 'package:cure_app/features/Doctors/domain/use%20cases/get_all_doctors_use_case.dart';
import 'package:cure_app/features/Doctors/domain/use%20cases/get_doctor_details_use_case.dart';
import 'package:cure_app/features/Doctors/domain/use%20cases/get_nearest_doctors_use_case.dart';
import 'package:cure_app/features/Doctors/presentation/view%20model/Doctors%20Cubit/doctors_cubit.dart';
import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/features/Favorite/presentation/view%20model/Favorite%20Cubit/favorite_cubit.dart';
import 'package:cure_app/features/Home/data/repo_impl/home_repo_impl.dart';
import 'package:cure_app/features/Home/domain/use%20cases/get_all_specialties_use_case.dart';
import 'package:cure_app/features/Home/presentation/view%20models/Home%20Cubit/home_cubit.dart';
import 'package:cure_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:cure_app/features/booking/presentation/view%20model/Booking%20Cubit/booking_cubit.dart';
import 'package:cure_app/features/splash/presentation/pages/splash_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(428, 926),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => sl<AuthCubit>()),
            BlocProvider(create: (_) => sl<FavoriteCubit>()),
            BlocProvider(
              create: (context) => BookingCubit(
                CreateBookingUseCase(
                  repo: BookingRepoImpl(dioService: DioService()),
                ),
                SearchBookingUseCase(
                  repo: BookingRepoImpl(dioService: DioService()),
                ),
                GetAvailableSlotsUseCase(
                  repo: BookingRepoImpl(dioService: DioService()),
                ),
                CancelAppointmentUseCase(
                  repo: BookingRepoImpl(dioService: DioService()),
                ),
                RescheduleBookingUseCase(
                  repo: BookingRepoImpl(dioService: DioService()),
                ),
              ),
            ),
            BlocProvider(
              create: (context) => DoctorsCubit(
                GetAllDoctorsInSpecialistUseCase(
                  repo: DoctorsRepoImpl(dioService: DioService()),
                ),
                GetAllDoctorsUseCase(
                  repo: DoctorsRepoImpl(dioService: DioService()),
                ),
                GetNearestDoctorsUseCase(
                  repo: DoctorsRepoImpl(dioService: DioService()),
                ),
                GetDoctorDetailsUseCase(
                  repo: DoctorsRepoImpl(dioService: DioService()),
                ),
              ),
            ),
            BlocProvider(
              create: (context) => HomeCubit(
                GetAllSpecialtiesUseCase(
                  repo: HomeRepoImpl(dioService: DioService()),
                ),
              ),
            ),
          ],
          child: MaterialApp(
            navigatorKey: navigatorKey,
            title: 'Cure App',
            theme: AppTheme.lightTheme,
            debugShowCheckedModeBanner: false,
            onGenerateRoute: generateRoutes,
            home: const SplashPage(),
          ),
        );
      },
    );
  }
}
