import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../core/constants/api_constants.dart';
import '../../datasources/local/secure_storage.dart';
import '../../models/project_model.dart';
import '../../models/overview_metrics_model.dart';
import '../../models/api_response.dart';

class RevenueCatApiClient {
  final SecureStorage secureStorage;

  RevenueCatApiClient({required this.secureStorage});

  Future<String?> _getAccessToken() async {
    return await secureStorage.getAccessToken();
  }

  Future<Map<String, String>> _getHeaders() async {
    final token = await _getAccessToken();
    return {
      ApiConstants.authorizationHeader: '${ApiConstants.bearerPrefix} $token',
      ApiConstants.contentTypeHeader: ApiConstants.contentTypeJson,
    };
  }

  Future<http.Response> _get(String endpoint) async {
    final headers = await _getHeaders();
    final uri = Uri.parse('${ApiConstants.baseUrl}$endpoint');
    
    try {
      final response = await http
          .get(uri, headers: headers)
          .timeout(ApiConstants.connectionTimeout);
      return response;
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<ApiResponse<ProjectModel>> getProjects() async {
    final response = await _get(ApiConstants.projects);
    
    if (response.statusCode == 200) {
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return ApiResponse.fromJson(
        json,
        (item) => ProjectModel.fromJson(item),
      );
    } else if (response.statusCode == 401) {
      throw Exception('Invalid API key');
    } else if (response.statusCode == 403) {
      throw Exception('Access forbidden');
    } else if (response.statusCode == 429) {
      throw Exception('Rate limit exceeded');
    } else {
      throw Exception('Failed to load projects: ${response.statusCode}');
    }
  }

  Future<OverviewMetricsModel> getOverviewMetrics(
    String projectId, {
    String? currency,
  }) async {
    String endpoint = ApiConstants.projectMetrics(projectId);
    if (currency != null) {
      endpoint += '?currency=$currency';
    }
    
    final response = await _get(endpoint);
    
    if (response.statusCode == 200) {
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return OverviewMetricsModel.fromJson(json);
    } else if (response.statusCode == 401) {
      throw Exception('Invalid API key');
    } else if (response.statusCode == 403) {
      throw Exception('Access forbidden');
    } else if (response.statusCode == 429) {
      throw Exception('Rate limit exceeded');
    } else {
      throw Exception('Failed to load metrics: ${response.statusCode}');
    }
  }

  // OAuth: Trocar código de autorização por tokens
  Future<Map<String, dynamic>> exchangeCodeForTokens({
    required String code,
    required String codeVerifier,
  }) async {
    final uri = Uri.parse(ApiConstants.oauthToken);
    final body = {
      'grant_type': 'authorization_code',
      'code': code,
      'redirect_uri': ApiConstants.redirectUri,
      'client_id': ApiConstants.clientId,
      'code_verifier': codeVerifier,
    };

    try {
      final response = await http
          .post(
            uri,
            headers: {
              ApiConstants.contentTypeHeader: ApiConstants.contentTypeFormUrlEncoded,
            },
            body: body,
          )
          .timeout(ApiConstants.connectionTimeout);

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      } else {
        throw Exception('Failed to exchange code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Token exchange error: $e');
    }
  }

  // OAuth: Refresh access token
  Future<Map<String, dynamic>> refreshAccessToken(String refreshToken) async {
    final uri = Uri.parse(ApiConstants.oauthToken);
    final body = {
      'grant_type': 'refresh_token',
      'refresh_token': refreshToken,
      'client_id': ApiConstants.clientId,
    };

    try {
      final response = await http
          .post(
            uri,
            headers: {
              ApiConstants.contentTypeHeader: ApiConstants.contentTypeFormUrlEncoded,
            },
            body: body,
          )
          .timeout(ApiConstants.connectionTimeout);

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      } else {
        throw Exception('Failed to refresh token: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Token refresh error: $e');
    }
  }
}

