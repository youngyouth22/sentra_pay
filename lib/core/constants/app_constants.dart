/// Central constants for the Sentra Pay application.
class AppConstants {
  AppConstants._();

  // ---------------------------------------------------------------------------
  // API
  // ---------------------------------------------------------------------------

  /// Base URL for the Sentra Gateway backend.
  static const String baseUrl = 'https://sentra-gateway.onrender.com';

  /// API key injected into every request via [AuthInterceptor].
  /// In production, load this from a secure vault / environment variable.
  static const String apiKey = 'sentra_0211dbd6a9f54aac943c583334d3494d74971df9db2d1927';

  static const String apiKeyHeader = 'x-api-key';

  // ---------------------------------------------------------------------------
  // Deep Linking (Silent Auth OAuth redirect)
  // ---------------------------------------------------------------------------

  /// Custom URI scheme used by the telecom OAuth flow.
  static const String deepLinkScheme = 'sentrapay';

  /// Full redirect URI sent during Silent Auth init.
  static const String redirectUri = 'sentrapay://auth/callback';

  // ---------------------------------------------------------------------------
  // Timeouts
  // ---------------------------------------------------------------------------

  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}
