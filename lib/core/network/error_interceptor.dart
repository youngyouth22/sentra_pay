import 'package:dio/dio.dart';
import '../error/exceptions.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        throw NetworkException(message: 'Timeout error');
      case DioExceptionType.badResponse:
        final statusCode = err.response?.statusCode;
        if (statusCode == 401) {
          throw ServerException(message: 'Unauthorized');
        } else if (statusCode == 403) {
          throw ServerException(message: 'Forbidden');
        } else if (statusCode == 404) {
          throw ServerException(message: 'Not found');
        } else if (statusCode != null && statusCode >= 500) {
          throw ServerException(message: 'Internal server error');
        } else {
          throw ServerException(message: 'Unknown server error');
        }
      case DioExceptionType.cancel:
        throw NetworkException(message: 'Request cancelled');
      case DioExceptionType.connectionError:
        throw NetworkException(message: 'No internet connection');
      case DioExceptionType.unknown:
      default:
        throw ServerException(message: 'Unexpected error occurred');
    }
  }
}
