import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dio_client.dart';

/// Intercepteur Dio qui gère automatiquement :
/// - Injection du Bearer token dans les headers
/// - Refresh transparent si 401
/// - Déconnexion forcée après 3 échecs consécutifs
class AuthInterceptor extends Interceptor {
  final FlutterSecureStorage _secureStorage;
  final Dio _dio;
  int _refreshFailCount = 0;
  bool _isRefreshing = false;

  AuthInterceptor({
    required FlutterSecureStorage secureStorage,
    required Dio dio,
  })  : _secureStorage = secureStorage,
        _dio = dio;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Skip auth header for login / refresh
    final skipAuth = options.extra['skipAuth'] == true;
    if (!skipAuth) {
      final token = await _secureStorage.read(key: ApiConstants.accessTokenKey);
      if (token != null) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401 && !_isRefreshing) {
      _isRefreshing = true;
      try {
        final refreshToken = await _secureStorage.read(
          key: ApiConstants.refreshTokenKey,
        );

        if (refreshToken == null) {
          _forceLogout();
          return handler.reject(err);
        }

        // Attempt token refresh
        final response = await _dio.post(
          ApiConstants.refresh,
          data: {'refreshToken': refreshToken},
          options: Options(extra: {'skipAuth': true}),
        );

        final newAccessToken = response.data['accessToken'] as String?;
        final newRefreshToken = response.data['refreshToken'] as String?;

        if (newAccessToken == null) {
          _refreshFailCount++;
          if (_refreshFailCount >= 3) _forceLogout();
          return handler.reject(err);
        }

        // Store new tokens
        await _secureStorage.write(
          key: ApiConstants.accessTokenKey,
          value: newAccessToken,
        );
        if (newRefreshToken != null) {
          await _secureStorage.write(
            key: ApiConstants.refreshTokenKey,
            value: newRefreshToken,
          );
        }

        _refreshFailCount = 0;
        _isRefreshing = false;

        // Retry original request with new token
        final retryOptions = err.requestOptions;
        retryOptions.headers['Authorization'] = 'Bearer $newAccessToken';
        final retryResponse = await _dio.fetch(retryOptions);
        return handler.resolve(retryResponse);
      } catch (_) {
        _refreshFailCount++;
        _isRefreshing = false;
        if (_refreshFailCount >= 3) _forceLogout();
        return handler.reject(err);
      }
    }

    handler.next(err);
  }

  void _forceLogout() {
    _secureStorage.deleteAll();
    _refreshFailCount = 0;
    // Navigation to login is handled via auth state provider
    // The secure storage deletion triggers a state change detected by the router guard
  }
}
