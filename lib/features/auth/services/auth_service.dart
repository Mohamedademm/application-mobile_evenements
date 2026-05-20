import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../core/network/dio_client.dart';

class AuthService {
  final Dio _dio;
  final FlutterSecureStorage _secureStorage;

  AuthService({
    required Dio dio,
    required FlutterSecureStorage secureStorage,
  })  : _dio = dio,
        _secureStorage = secureStorage;

  Future<void> login({required String email, required String password}) async {
    try {
      // MOCK API: Simulation d'une latence réseau
      await Future.delayed(const Duration(milliseconds: 800));

      // On sauvegarde des faux tokens pour simuler une session valide
      await _secureStorage.write(
          key: ApiConstants.accessTokenKey, value: 'mock_jwt_access_token');
      await _secureStorage.write(
          key: ApiConstants.refreshTokenKey, value: 'mock_jwt_refresh_token');
          
    } catch (e) {
      throw Exception('Une erreur inattendue est survenue.');
    }
  }

  Future<void> logout() async {
    try {
      // MOCK API: Simulation d'une latence réseau
      await Future.delayed(const Duration(milliseconds: 400));
    } finally {
      await _secureStorage.deleteAll();
    }
  }

  Future<bool> checkSession() async {
    final token = await _secureStorage.read(key: ApiConstants.accessTokenKey);
    return token != null;
  }

  String _handleDioError(DioException e) {
    if (e.response?.statusCode == 401) {
      return 'Email ou mot de passe incorrect.';
    }
    if (e.response?.statusCode == 429) {
      return 'Trop de tentatives. Veuillez réessayer plus tard.';
    }
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return 'Le serveur met trop de temps à répondre.';
    }
    return 'Erreur de connexion au serveur.';
  }
}
