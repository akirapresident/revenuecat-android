import '../data/datasources/local/secure_storage.dart';
import '../data/datasources/remote/revenuecat_api_client.dart';

class AuthService {
  final SecureStorage secureStorage;
  final RevenueCatApiClient apiClient;

  AuthService({
    required this.secureStorage,
    required this.apiClient,
  });

  // OAuth: Salvar tokens após troca de código
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await secureStorage.saveAccessToken(accessToken);
    await secureStorage.saveRefreshToken(refreshToken);
  }

  // OAuth: Trocar código por tokens
  Future<bool> exchangeCodeForTokens({
    required String code,
    required String codeVerifier,
  }) async {
    try {
      final response = await apiClient.exchangeCodeForTokens(
        code: code,
        codeVerifier: codeVerifier,
      );

      final accessToken = response['access_token'] as String;
      final refreshToken = response['refresh_token'] as String?;

      if (accessToken.isNotEmpty && refreshToken != null) {
        await saveTokens(
          accessToken: accessToken,
          refreshToken: refreshToken,
        );
        return true;
      }

      return false;
    } catch (e) {
      return false;
    }
  }

  // OAuth: Refresh token
  Future<bool> refreshToken() async {
    try {
      final refreshToken = await secureStorage.getRefreshToken();
      if (refreshToken == null) return false;

      final response = await apiClient.refreshAccessToken(refreshToken);

      final newAccessToken = response['access_token'] as String;
      final newRefreshToken = response['refresh_token'] as String?;

      if (newAccessToken.isNotEmpty && newRefreshToken != null) {
        await saveTokens(
          accessToken: newAccessToken,
          refreshToken: newRefreshToken,
        );
        return true;
      }

      return false;
    } catch (e) {
      return false;
    }
  }

  Future<bool> isAuthenticated() async {
    return await secureStorage.isAuthenticated();
  }

  Future<void> logout() async {
    await secureStorage.clearAll();
  }

  Future<String?> getAccessToken() async {
    return await secureStorage.getAccessToken();
  }
}

