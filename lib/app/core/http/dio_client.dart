import 'dart:async';
import 'dart:developer';

import 'package:dajajati/app/core/services/secure_storage_service.dart';
import 'package:dajajati/app/core/services/shared_prefs_service.dart';
import 'package:dajajati/features/auth/controllers/auth_controller.dart';
import 'package:dajajati/features/auth/data/api/auth_apis.dart';
import 'package:dajajati/features/auth/data/mapper/auth_mapper.dart';
import 'package:dajajati/features/auth/data/models/user_model.dart';
import 'package:dajajati/features/auth/data/params/refresh_token_params.dart';
import 'package:dajajati/ui/app_routes.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart' hide Response;
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:dajajati/app/core/translation/app_strings.dart';

import 'api_error.dart';
import 'end_points.dart';

const kAuthorizationHeader = 'authorization';
const kAcceptLanguageHeader = 'accept-language';

class DioClient {
  late Dio _instance;

  DioClient() {
    _instance = _getInitialInstance();
  }

  void setHeader(String key, String value) {
    _instance.options.headers.remove(key);
    _instance.options.headers.putIfAbsent(key, () => value);
  }

  void removeHeader(String key) {
    _instance.options.headers.remove(key);
  }

  static Dio _getInitialInstance() {
    final dio = Dio();

    dio.options.baseUrl = EndPoints.baseUrl;
    dio.options.connectTimeout = 20.seconds;
    dio.options.receiveTimeout = 3.minutes;
    dio.options.sendTimeout = 1.minutes;

    dio.options.headers.addAll({
      'content-type': 'application/json',
      'Accept': 'application/json',
    });

    if (kDebugMode) {
      dio.interceptors.add(
        PrettyDioLogger(
          request: true,
          requestBody: true,
          requestHeader: true,
          responseBody: true,
          responseHeader: false,
          error: true,
        ),
      );
    }

    dio.interceptors.add(AuthInterceptor(dio));

    return dio;
  }

  Dio getInstance() => _instance;

  static ApiError handleDioError(DioException error) {
    var type = ApiErrorType.unexpected;
    String? message = AppStrings.errorsUnknown.tr;

    switch (error.type) {
      case DioExceptionType.connectionError:
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.unknown:
        type = ApiErrorType.network;
        message = AppStrings.errorsConnection.tr;
        break;

      case DioExceptionType.badResponse:
        switch (error.response?.statusCode) {
          case 400:
          case 402:
          case 422:
          case 405:
            type = ApiErrorType.badRequest;
            message = _normalizeErrorMessage(error.response?.data?['message']);
            break;

          case 401:
            type = ApiErrorType.unauthorized;
            message = _normalizeErrorMessage(error.response?.data?['message']);
            break;

          case 403:
            type = ApiErrorType.forbidden;
            message = _normalizeErrorMessage(error.response?.data?['message']);
            break;

          case 404:
            type = ApiErrorType.notFound;
            message = _normalizeErrorMessage(error.response?.data?['message']);
            break;

          case 408:
            type = ApiErrorType.requestTimeout;
            break;

          case 409:
            type = ApiErrorType.conflict;
            break;

          case 500:
            type = ApiErrorType.internalServer;
            break;

          case 502:
            type = ApiErrorType.badGateway;
            break;
        }
        break;

      case DioExceptionType.badCertificate:
        type = ApiErrorType.badGateway;
        break;

      case DioExceptionType.cancel:
        type = ApiErrorType.cancelled;
        break;
    }

    return ApiError(type, message: message);
  }

  static String _normalizeErrorMessage(dynamic message) {
    if (message is String) {
      return message;
    } else if (message is List) {
      return message.whereType<String>().join('\n');
    } else if (message is Map) {
      final error =
          message.values.whereType<String>().join('\n') +
          (message.values.whereType<List>().isNotEmpty
              ? message.values
                    .whereType<List>()
                    .join('\n')
                    .replaceAll('[', '')
                    .replaceAll(']', '')
              : '');
      return error;
    } else {
      return AppStrings.errorsUnknown.tr;
    }
  }
}

class AuthInterceptor extends Interceptor {
  final Dio dio;

  AuthInterceptor(this.dio);

  static bool _isRefreshing = false;

  static final List<Completer<Response>> _requestQueue = [];

  static const List<String> skipAuthEndpoints = [
    EndPoints.login,
    EndPoints.register,
    EndPoints.sendOtp,
    EndPoints.refreshToken,
  ];

  static const List<String> skipLogoutEndpoints = [
    EndPoints.usersAddresses,
    EndPoints.popup,
    EndPoints.splashs,
    EndPoints.downloadSplash,
    EndPoints.appIcon,
    EndPoints.cart,
    EndPoints.authMe,
  ];

  bool _containsEndpoint(String path, List<String> endpoints) {
    return endpoints.any((e) => path.contains(e));
  }

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (_containsEndpoint(options.path, skipAuthEndpoints)) {
      return handler.next(options);
    }

    final storage = Get.find<SecureStorageService>();
    final token = await storage.getAccessToken();

    if (token != null) {
      log(token, name: 'User Token');
      options.headers['Authorization'] = 'Bearer $token';
    }

    handler.next(options);
  }

  @override
  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final request = err.requestOptions;

    // 1. Only handle 401s and ignore specific auth endpoints (like the login itself)
    if (err.response?.statusCode != 401 ||
        _containsEndpoint(request.path, skipAuthEndpoints)) {
      return handler.next(err);
    }

    try {
      // 2. Attempt the token refresh and retry the request
      final response = await _handle401(request);
      return handler.resolve(response);
    } catch (e) {
      // 3. Refresh failed. Check if this specific request should trigger a logout.
      bool shouldSkipLogout = _containsEndpoint(
        request.path,
        skipLogoutEndpoints,
      );

      if (!shouldSkipLogout) {
        await _logout();
      }

      return handler.next(err);
    }
  }

  Future<Response> _handle401(RequestOptions request) async {
    final completer = Completer<Response>();

    _requestQueue.add(completer);

    if (!_isRefreshing) {
      _isRefreshing = true;

      try {
        await _refreshToken();

        final storage = Get.find<SecureStorageService>();
        final newToken = await storage.getAccessToken();

        for (final reqCompleter in _requestQueue) {
          final response = await dio.fetch(
            request.copyWith(
              headers: {
                ...request.headers,
                'Authorization': 'Bearer $newToken',
              },
            ),
          );

          reqCompleter.complete(response);
        }

        _requestQueue.clear();
      } catch (e) {
        for (final reqCompleter in _requestQueue) {
          reqCompleter.completeError(e);
        }

        _requestQueue.clear();

        rethrow;
      } finally {
        _isRefreshing = false;
      }
    }

    return completer.future;
  }

  Future<void> _refreshToken() async {
    final storage = Get.find<SecureStorageService>();

    final token = await storage.getAccessToken();
    final refreshToken = await storage.getRefreshToken();

    if (refreshToken == null) {
      throw Exception('No refresh token');
    }

    final headers = dio.options.headers;
    headers.addIf(token != null, kAuthorizationHeader, 'Bearer $token');
    final Dio refreshDio = Dio(
      BaseOptions(
        baseUrl: dio.options.baseUrl,
        connectTimeout: dio.options.connectTimeout,
        receiveTimeout: dio.options.receiveTimeout,
        sendTimeout: dio.options.sendTimeout,
        headers: headers,
      ),
    );

    if (kDebugMode) {
      refreshDio.interceptors.add(
        PrettyDioLogger(
          request: true,
          requestBody: true,
          requestHeader: true,
          responseBody: true,
          responseHeader: false,
          error: true,
        ),
      );
    }

    final apis = AuthApis(refreshDio);

    final data = await apis.refreshToken(
      params: RefreshTokenParams(refreshToken: refreshToken),
    );

    await storage.setAccessToken(data?.accessToken ?? '');
    await storage.setRefreshToken(data?.refreshToken ?? '');
  }

  Future<void> _logout() async {
    final storage = Get.find<SecureStorageService>();

    await storage.deleteAccessToken();
    await storage.deleteRefreshToken();

    Get.find<SharedPrefsService>().deleteUserFromLocal();

    Get.find<AuthController>().user = UserModel().toDomain();
    if (Get.currentRoute != AppRoutes.loginRoute) {
      Get.offAllNamed(AppRoutes.loginRoute);
    }
  }
}
