import 'package:cure_app/core/bloc/app_bloc_observer.dart';
import 'package:cure_app/core/helpers/app_local_storage_helper.dart';
import 'package:cure_app/core/logging/app_logger.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/foundation.dart';

class AppInitialization {
  final AppLogger appLogger;
  final LocalStorageService localStorageService;

  AppInitialization({
    required this.appLogger,
    required this.localStorageService,
  });

  Future<void> initialize() async {
    try {
      appLogger.initialize();
      Bloc.observer = AppBlocObserver();
      appLogger.info('Application initialized successfully.⭐');
    } catch (error, stackTrace) {
      appLogger.error('Application initialization failed.', error, stackTrace);
      rethrow;
    }

    FlutterError.onError = (FlutterErrorDetails details) {
      if (kDebugMode) {
        FlutterError.presentError(details);
      }
      appLogger.error('FlutterError', details.exception, details.stack);
    };
    PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {
      appLogger.error('Uncaught (PlatformDispatcher)', error, stack);
      return true;
    };
  }
}
