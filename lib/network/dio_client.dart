import 'package:beni_suif_api/network/api_constants.dart';
import 'package:dio/dio.dart';

class DioClient {
  DioClient._();

  static final Duration _timeout = const Duration(seconds: 30);

  static Dio getClient() {
    return Dio()
      ..options.baseUrl = ApiConstants.baseUrl
      ..options.connectTimeout = _timeout
      ..options.receiveTimeout = _timeout
      ..options.sendTimeout = _timeout
    ..options.headers={'Content-Type': 'application/json'}
      ..interceptors.addAll([LogInterceptor(requestBody: true, responseBody: true), AuthInterceptor()]);
  }
}

class AuthInterceptor extends InterceptorsWrapper{
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if(options.path == ApiConstants.loginEndpoint || options.path ==ApiConstants.registerEndpoint){
      print('No token needed for ${options.uri}');
      return handler.next(options);
    }else{
      options.headers = {'authorization': 'Bearer ${ApiConstants.token}'};
      // super.onRequest(options, handler);
      handler.next(options);
    }
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if(err.response?.statusCode == 401){
      print('Unauthorized request to ${err.requestOptions.uri}');
      // Handle unauthorized error, e.g., redirect to login
    }
    handler.next(err);
  }

}
