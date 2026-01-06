import 'package:flutter/foundation.dart';
import '../../../services/auth_service.dart';
import '../../../core/utils/pkce_helper.dart';
import '../../../core/constants/api_constants.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService authService;
  
  bool _isAuthenticated = false;
  bool _isLoading = true;
  String? _errorMessage;
  String? _codeVerifier;
  String? _codeChallenge;

  AuthProvider({required this.authService}) {
    _checkAuthStatus();
  }

  bool get isAuthenticated => _isAuthenticated;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> _checkAuthStatus() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      _isAuthenticated = await authService.isAuthenticated();
    } catch (e) {
      _errorMessage = 'Error checking authentication status';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Gerar URL de autorização OAuth
  String generateAuthUrl() {
    _codeVerifier = PKCEHelper.generateCodeVerifier();
    _codeChallenge = PKCEHelper.generateCodeChallenge(_codeVerifier!);
    
    final params = {
      'client_id': ApiConstants.clientId,
      'response_type': 'code',
      'redirect_uri': ApiConstants.redirectUri,
      'scope': ApiConstants.scopes,
      'code_challenge': _codeChallenge!,
      'code_challenge_method': 'S256',
    };

    final queryString = params.entries
        .map((e) => '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
        .join('&');

    return '${ApiConstants.oauthAuthorize}?$queryString';
  }

  // Processar código de autorização
  Future<bool> handleAuthorizationCode(String code) async {
    if (_codeVerifier == null) {
      _errorMessage = 'Code verifier not found. Please try again.';
      notifyListeners();
      return false;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final success = await authService.exchangeCodeForTokens(
        code: code,
        codeVerifier: _codeVerifier!,
      );
      
      if (success) {
        _isAuthenticated = true;
        _errorMessage = null;
        _codeVerifier = null; // Limpar após uso
      } else {
        _errorMessage = 'Failed to exchange authorization code for tokens.';
        _isAuthenticated = false;
      }
      
      return success;
    } catch (e) {
      _errorMessage = 'Login failed: ${e.toString()}';
      _isAuthenticated = false;
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await authService.logout();
    _isAuthenticated = false;
    _errorMessage = null;
    _codeVerifier = null;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}

