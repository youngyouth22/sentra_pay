class ServerException implements Exception {
  final String message;
  final int? statusCode;
  ServerException({this.message = 'Server Error', this.statusCode});
}

class CacheException implements Exception {
  final String message;
  CacheException({this.message = 'Cache Error'});
}

class NetworkException implements Exception {
  final String message;
  NetworkException({this.message = 'Network Error'});
}

/// Thrown when the Silent Auth or Device Bind flow encounters an error.
class AuthException implements Exception {
  final String message;
  AuthException({this.message = 'Authentication Error'});
}

/// Thrown when the KYC verification call fails.
class KycException implements Exception {
  final String message;
  KycException({this.message = 'KYC Verification Error'});
}
