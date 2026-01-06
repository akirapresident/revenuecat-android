import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../core/constants/api_constants.dart';

class SecureStorage {
  final FlutterSecureStorage _storage = const FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );

  // Access Token
  Future<String?> getAccessToken() async {
    return await _storage.read(key: ApiConstants.accessTokenStorageKey);
  }

  Future<void> saveAccessToken(String token) async {
    await _storage.write(key: ApiConstants.accessTokenStorageKey, value: token);
  }

  // Refresh Token
  Future<String?> getRefreshToken() async {
    return await _storage.read(key: ApiConstants.refreshTokenStorageKey);
  }

  Future<void> saveRefreshToken(String token) async {
    await _storage.write(key: ApiConstants.refreshTokenStorageKey, value: token);
  }

  // Code Verifier (temporário, para PKCE)
  Future<String?> getCodeVerifier() async {
    return await _storage.read(key: ApiConstants.codeVerifierStorageKey);
  }

  Future<void> saveCodeVerifier(String verifier) async {
    await _storage.write(key: ApiConstants.codeVerifierStorageKey, value: verifier);
  }

  Future<void> deleteCodeVerifier() async {
    await _storage.delete(key: ApiConstants.codeVerifierStorageKey);
  }

  // Auth Status
  Future<bool> isAuthenticated() async {
    final token = await getAccessToken();
    return token != null && token.isNotEmpty;
  }

  // Logout - limpa tudo
  Future<void> clearAll() async {
    await _storage.delete(key: ApiConstants.accessTokenStorageKey);
    await _storage.delete(key: ApiConstants.refreshTokenStorageKey);
    await _storage.delete(key: ApiConstants.codeVerifierStorageKey);
  }
}

