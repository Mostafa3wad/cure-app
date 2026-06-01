import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/features/auth/presentation/pages/signin_page.dart';
import 'package:cure_app/features/chat/domain/entities/start_chat_entity.dart';
import 'package:cure_app/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:cure_app/features/map/domain/entities/doctor_location_entity.dart';
import 'package:cure_app/features/chat/presentation/pages/chat_page.dart';
import 'package:cure_app/features/chat/presentation/pages/chat_search_page.dart';
import 'package:cure_app/features/map/presentation/cubit/map_cubit.dart';
import 'package:cure_app/features/map/presentation/pages/loading_location_page.dart';
import 'package:cure_app/features/map/presentation/pages/map_page.dart';
import 'package:cure_app/features/map/presentation/pages/map_sort_doctors.dart';
import 'package:cure_app/features/map/presentation/pages/search_by_patient_location_page.dart';
import 'package:cure_app/features/notifications/presentation/pages/notifications_page.dart';
import 'package:cure_app/features/payment/presentation/cubit/payment_cubit.dart';
import 'package:cure_app/features/payment/presentation/pages/add_new_card_page.dart';
import 'package:cure_app/features/payment/presentation/pages/payment_method_page.dart';
import 'package:cure_app/features/payment/presentation/pages/visa_version_page.dart';
import 'package:cure_app/features/profile/presetation/pages/edit_profile_page.dart';
import 'package:cure_app/features/profile/presetation/pages/profile_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../constants/route_names.dart';

Route<dynamic> generateRoutes(RouteSettings settings) {
  switch (settings.name) {
    case RouteNames.settings:
      return MaterialPageRoute<dynamic>(builder: (_) => const SettingsPage());

    //============ Auth ==============
    case RouteNames.signIn:
      return MaterialPageRoute<dynamic>(builder: (_) => SigninPage());

    case RouteNames.signUp:
      return MaterialPageRoute<dynamic>(builder: (_) => SigninPage());

    //============ Profile ==============
    case RouteNames.profile:
      return MaterialPageRoute<dynamic>(builder: (_) => const ProfilePage());

    case RouteNames.editProfile:
      return MaterialPageRoute<dynamic>(
        builder: (_) => const EditProfilePage(),
      );

    //============ Payment ==============
    case RouteNames.addNewCard:
      return MaterialPageRoute<dynamic>(
        builder: (_) {
          return BlocProvider(
            create: (context) => sl<PaymentCubit>(),
            child: const AddNewCardPage(),
          );
        },
      );

    case RouteNames.visaVersio:
      return MaterialPageRoute<dynamic>(
        builder: (_) => BlocProvider(
          create: (context) => sl<PaymentCubit>(),
          child: const VisaVersionPage(),
        ),
      );

    case RouteNames.paymentMethod:
      return MaterialPageRoute<dynamic>(
        builder: (_) => BlocProvider(
          create: (context) => sl<PaymentCubit>(),
          child: const PaymentMethodPage(),
        ),
      );

    //============ Chat ==============
    case RouteNames.chatSearch:
      return MaterialPageRoute<dynamic>(
        builder: (_) => BlocProvider(
          create: (context) => sl<ChatCubit>(),
          child: const ChatSearchPage(),
        ),
      );

    case RouteNames.chatDetail:
      final StartChatEntity chat = settings.arguments as StartChatEntity;
      return MaterialPageRoute<dynamic>(
        builder: (_) => BlocProvider(
          create: (context) => sl<ChatCubit>(),
          child: ChatPage(chat: chat),
        ),
      );

    //========== Notifications ===========
    case RouteNames.notifications:
      return MaterialPageRoute<dynamic>(
        builder: (_) => const NotificationsPage(),
      );

    //========== Map ===========
    case RouteNames.loadingLocation:
      return MaterialPageRoute<dynamic>(
        builder: (_) => BlocProvider(
          create: (context) => sl<MapCubit>(),
          child: const LoadingLocationPage(),
        ),
      );
    case RouteNames.searchByLocation:
      final doctors = settings.arguments as List<DoctorLocationEntity>;
      return MaterialPageRoute<dynamic>(
        builder: (_) => BlocProvider(
          create: (context) => sl<MapCubit>(),
          child: SearchByLocationPage(doctors: doctors),
        ),
      );

    case RouteNames.map:
      return MaterialPageRoute<dynamic>(
        builder: (_) => BlocProvider(
          create: (context) => sl<MapCubit>(),
          child: const MapPage(),
        ),
      );

    case RouteNames.mapSprt:
      final args = settings.arguments as MapSortArgs;
      return MaterialPageRoute<dynamic>(
        builder: (_) => BlocProvider(
          create: (context) => sl<MapCubit>(),
          child: MapSortDoctors(args: args),
        ),
      );

    // =========== Error =============
    default:
      return MaterialPageRoute<dynamic>(
        builder: (_) => const Scaffold(), // todo: build Error page
      );
  }
}
