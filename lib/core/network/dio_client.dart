import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'auth_interceptor.dart';

/// Client Dio singleton configuré pour toute l'application.
class DioClient {
  DioClient._();

  static final DioClient instance = DioClient._();

  late final Dio _dio;

  void init({required FlutterSecureStorage secureStorage}) {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 15),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    _dio.interceptors.addAll([
      AuthInterceptor(secureStorage: secureStorage, dio: _dio),
      LogInterceptor(
        requestBody: false,
        responseBody: false,
        error: true,
        logPrint: (obj) {
          // Only log in debug — never in release
          assert(() {
            // ignore: avoid_print
            print('[DIO] $obj');
            return true;
          }());
        },
      ),
    ]);
  }

  Dio get dio => _dio;
}

/// Constantes API centralisées.
class ApiConstants {
  ApiConstants._();

  // Base URL — à remplacer par la valeur depuis --dart-define ou .env
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.example.com/v1',
  );

  // Auth
  static const String login = '/auth/login';
  static const String refresh = '/auth/refresh';
  static const String logout = '/auth/logout';

  // Admin
  static const String stats = '/admin/stats';
  static const String statsTimeline = '/admin/stats/timeline';
  static const String events = '/admin/events';
  static const String profile = '/admin/profile';
  static const String fcmToken = '/admin/fcm-token';
  static const String notifications = '/admin/notifications';

  // Keys for secure storage
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String adminDataKey = 'admin_data';
}
