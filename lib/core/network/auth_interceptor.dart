import 'package:dio/dio.dart';
import '../constants/app_constants.dart';

/// Interceptor that automatically injects the [AppConstants.apiKeyHeader]
/// into every outgoing request. This is required by the Sentra Gateway.
class AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers[AppConstants.apiKeyHeader] = AppConstants.apiKey;
    super.onRequest(options, handler);
  }
}
