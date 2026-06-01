import 'package:cure_app/core/di/injection_container.dart' as di;
import 'package:cure_app/core/helpers/app_local_storage_helper.dart';
import 'package:cure_app/core/initialization/app_initialization.dart';
import 'package:cure_app/core/logging/app_logger.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/adapters.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ScreenUtil.ensureScreenSize();
  await Hive.initFlutter();
  await dotenv.load(fileName: '.env');
  // ✅ Initialize dependency injection
  await di.init();

  final appLogger = AppLogger();
  final localStorageService = di.sl<LocalStorageService>();
  await localStorageService.init();

  final appInitializer = AppInitialization(
    appLogger: appLogger,
    localStorageService: localStorageService,
  );

  await appInitializer.initialize();
  appLogger.info('🚀 App starting…');

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarIconBrightness: Brightness.dark,
      systemNavigationBarDividerColor: Colors.transparent,
      systemNavigationBarContrastEnforced: false,
      systemStatusBarContrastEnforced: false,
      statusBarBrightness: Brightness.dark,
    ),
  );
  runApp(const MyApp());
}
