class ApiConstants {
  static const String baseUrl = 'https://api.revenuecat.com/v2';
  static const String oauthBaseUrl = 'https://api.revenuecat.com/oauth2';

  // OAuth Endpoints
  static const String oauthAuthorize = '$oauthBaseUrl/authorize';
  static const String oauthToken = '$oauthBaseUrl/token';

  // API Endpoints
  static const String projects = '/projects';
  static String projectMetrics(String projectId) =>
      '/projects/$projectId/metrics/overview';

  // Headers
  static const String authorizationHeader = 'Authorization';
  static const String bearerPrefix = 'Bearer';
  static const String contentTypeHeader = 'Content-Type';
  static const String contentTypeJson = 'application/json';
  static const String contentTypeFormUrlEncoded =
      'application/x-www-form-urlencoded';

  // Timeouts
  static const Duration connectionTimeout = Duration(seconds: 10);
  static const Duration receiveTimeout = Duration(seconds: 10);

  // Storage Keys
  static const String accessTokenStorageKey = 'revenuecat_access_token';
  static const String refreshTokenStorageKey = 'revenuecat_refresh_token';
  static const String codeVerifierStorageKey = 'revenuecat_code_verifier';

  // OAuth Configuration
  static const String clientId = 'UmV2ZW51ZUNhdCBNb2JpbGUgQXBw';
  // Note: Client Secret not needed for public clients (mobile apps)
  // Redirect URI - HTTPS URL configured in RevenueCat OAuth client
  // This URL redirects to the app's custom scheme (revenuecatmobile://)
  static const String redirectUri = 'https://akirapresident.github.io/revenuecat-android/oauth/callback';

  // OAuth Scopes
  static const String scopes =
      'project_configuration:projects:read project_configuration:apps:read customer_information:purchases:read customer_information:subscriptions:read charts_metrics:overview:read';
}
