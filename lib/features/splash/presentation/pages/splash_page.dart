// ignore_for_file: use_build_context_synchronously

import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/core/helpers/app_local_storage_helper.dart';
import 'package:cure_app/core/helpers/location_helper.dart';
import 'package:cure_app/core/helpers/notification_helper.dart';
import 'package:cure_app/core/models/user_model.dart';
import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/extenstions/extenstions.dart';
import 'package:cure_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:cure_app/features/center_home/presentation/pages/center_home.dart';
import 'package:cure_app/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:cure_app/features/splash/presentation/widgets/splash_loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});
  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  final LocalStorageService _localStorageService = sl<LocalStorageService>();
  final AuthCubit _authCubit = sl<AuthCubit>();
  @override
  void initState() {
    super.initState();
    _setupSystemUI();
    _initPermissions();
  }

  Future<void> _setupSystemUI() async {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
    );
  }

  Future<void> _refreshToken() async {
    _authCubit.refreshToken().then((isSuccess) {
      if (isSuccess) {
        context.pushAndRemoveUntil(const CenterHomePage());
      } else {
        context.pushAndRemoveUntil(const OnboardingPage());
      }
    });
  }

  Future<void> _initPermissions() async {
    await NotificationHelper.initialize();
    await NotificationHelper.requestNotificationPermission();
    await LocationHelper.requestLocationPermission();

    final String? accessToken = await _localStorageService.getAccessToken();
    final UserModel? user = _localStorageService.getCachedUser();

    if (accessToken != null && user != null) {
      _refreshToken();
    } else {
      context.pushAndRemoveUntil(const OnboardingPage());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColours.primarycolor,
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              SvgPicture.asset(AppAssets.heartPulse, width: 60.w, height: 60.h),
              const Spacer(),
              const SplashLoading(),
            ],
          ),
        ),
      ),
    );
  }
}
