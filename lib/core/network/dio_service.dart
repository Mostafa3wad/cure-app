import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/core/helpers/app_local_storage_helper.dart';
import 'package:cure_app/core/logging/app_logger.dart';
import 'package:cure_app/core/navigation/app_navigator.dart';
import 'package:cure_app/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:flutter/material.dart';
import 'package:synchronized/synchronized.dart';
import 'package:cure_app/core/network/api_endpoints.dart';
import 'package:cure_app/core/network/network_info.dart';
import 'package:dio/dio.dart';

class DioService {
  final Dio dio;
  final LocalStorageService _localStorageService = sl<LocalStorageService>();
  final bool isProd;
  final _refreshLock = Lock();
  AppLogger logger = AppLogger();

  DioService({this.isProd = true})
    : dio = Dio(
        BaseOptions(
          baseUrl: ApiEndpoints.baseUrl,
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
          headers: {'Content-Type': 'application/json'},
          validateStatus: (status) => status != null && status < 500,
        ),
      ) {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await _getToken();

          if (token != null && options.headers['Authorization'] == null) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          if (options.headers['Authorization'] == 'Bearer null') {
            options.headers.remove('Authorization');
          }

          if (!isProd) {
            logger.warning(
              '➡️ [Dio Request] ${options.method} ${options.uri}\n headers: ${options.headers}\n Body: ${options.data is FormData ? 'FormData with ${options.data.fields.length} fields' : options.data}',
            );
          }

          return handler.next(options);
        },
        onResponse: (response, handler) {
          if (!isProd) {
            logger.warning(
              "✅ [Dio Response] ${response.statusCode} ${response.requestOptions.uri}\n data: ${response.data}\n",
            );
          }
          return handler.next(response);
        },
        onError: (DioException e, handler) async {
          final isTokenExpired = e.response?.statusCode == 401;

          if (isTokenExpired) {
            try {
              await _refreshLock.synchronized(() async {
                final refreshed = await _refreshToken();

                if (refreshed) {
                  final newToken = await _getToken();

                  e.requestOptions.headers['Authorization'] =
                      'Bearer $newToken';

                  final cloneReq = await dio.fetch(e.requestOptions);

                  return handler.resolve(cloneReq);
                } else {
                  await _localStorageService.deleteTokens();
                  logger.error('🔴 Token refresh failed. Logging out...');

                  navigatorKey.currentState?.pushAndRemoveUntil(
                    MaterialPageRoute(
                      builder: (context) => const OnboardingPage(),
                    ),
                    (route) => false,
                  );
                }
              });
            } catch (err) {
              logger.error('🔴 Error refreshing token: $err');
            }
          }

          if (!isProd) {
            logger.error(
              "❌ [Dio Error] ${e.response?.statusCode} ${e.requestOptions.uri}\nMessage: ${e.message}\nError: ${e.response?.data}",
            );
          }

          return handler.next(e);
        },
      ),
    );
  }

  Future<bool> _refreshToken() async {
    try {
      final refreshToken = await _localStorageService.getRefreshToken();
      if (refreshToken == null) return false;
      final response = await _requestWithConnectionCheck(() async {
        final mergedOptions = _mergeOptions(null, useToken: true);
        return dio.post(
          ApiEndpoints.refreshToken,
          data: {'refreshToken': refreshToken},
          options: mergedOptions,
        );
      });

      if (response.statusCode == 200 && response.data != null) {
        final newAccess = response.data['accessToken'];
        final newRefresh = response.data['refreshToken'];

        if (newAccess != null && newRefresh != null) {
          await _localStorageService.cacheTokens(
            accessToken: newAccess,
            refreshToken: newRefresh,
          );
          logger.info('✅ Token refreshed successfully');
          return true;
        }
      }
      return false;
    } catch (e) {
      logger.error('❌ Token refresh failed: $e');
      return false;
    }
  }

  Future<String?> _getToken() {
    return _localStorageService.getAccessToken();
  }

  Future<Response> _requestWithConnectionCheck(
    Future<Response> Function() request,
  ) async {
    final NetworkInfo networkInfo = sl<NetworkInfo>();
    final hasNet = await networkInfo.isConnected;
    if (!hasNet) {
      throw Exception('No internet connection');
    }
    return await request();
  }

  Future<Response> get(
    String path, {
    Map<String, dynamic>? query,
    bool useToken = true,
    Options? options,
  }) async {
    return _requestWithConnectionCheck(() async {
      final mergedOptions = _mergeOptions(options, useToken: useToken);
      return dio.get(path, queryParameters: query, options: mergedOptions);
    });
  }

  Future<Response> post(
    String path, {
    dynamic data,
    bool useToken = true,
    Options? options,
    Map<String, dynamic>? query,
  }) async {
    return _requestWithConnectionCheck(() async {
      final mergedOptions = _mergeOptions(options, useToken: useToken);
      return dio.post(
        path,
        data: data,
        options: mergedOptions,
        queryParameters: query,
      );
    });
  }

  Future<Response> put(
    String path, {
    dynamic data,
    bool useToken = true,
    Options? options,
  }) async {
    return _requestWithConnectionCheck(() async {
      final mergedOptions = _mergeOptions(options, useToken: useToken);
      return dio.put(path, data: data, options: mergedOptions);
    });
  }

  Future<Response> delete(
    String path, {
    dynamic data,
    bool useToken = true,
    Options? options,
  }) async {
    return _requestWithConnectionCheck(() async {
      final mergedOptions = _mergeOptions(options, useToken: useToken);
      return dio.delete(path, data: data, options: mergedOptions);
    });
  }

  Future<Response> postMultipart(
    String path, {
    required Map<String, dynamic> data,
    bool useToken = true,
    Options? options,
  }) async {
    return _requestWithConnectionCheck(() async {
      final formData = FormData.fromMap(data);

      final mergedOptions = _mergeOptions(
        options,
        useToken: useToken,
        contentType: 'multipart/form-data',
      );

      return dio.post(path, data: formData, options: mergedOptions);
    });
  }

  Options _mergeOptions(
    Options? customOptions, {
    required bool useToken,
    String? contentType,
  }) {
    final headers = Map<String, dynamic>.from(customOptions?.headers ?? {});

    if (!useToken) headers['Authorization'] = null;

    if (contentType != null) {
      headers['Content-Type'] = contentType;
    }

    return Options(
      method: customOptions?.method,
      headers: headers.isEmpty ? null : headers,
      responseType: customOptions?.responseType,
      sendTimeout: customOptions?.sendTimeout,
      receiveTimeout: customOptions?.receiveTimeout,
      extra: customOptions?.extra,
    );
  }
}
