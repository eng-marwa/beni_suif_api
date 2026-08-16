import 'package:dio/dio.dart';

class ExceptionHandler {
  ExceptionHandler._();

  static String handleException(DioException error) {
    switch (error.type) {
      case .sendTimeout:
      case .connectionTimeout:
      case .receiveTimeout:
      case .transformTimeout:
        return 'Try Again, Time Out';
      case .connectionError:
        return 'Check Internet Connection';
      case .badResponse:
        // return _checkCode(error.response!);
        return error.response?.data['message'] ?? 'something went wrong';
      case .unknown:
        return error.response?.statusMessage ?? 'something went wrong';
      default:
        return 'Something went wrong';
    }
  }

  static String _checkCode(Response response) {
    switch (response.statusCode) {
      case 400:
        return 'invalid data';
      case 401:
        return 'Unauthorized';
      default:
        return response.statusMessage ?? 'something went wrong';
    }
  }
}


