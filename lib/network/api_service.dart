import 'package:beni_suif_api/models/request/login_request_body.dart';
import 'package:beni_suif_api/models/response/login_response.dart';
import 'package:beni_suif_api/network/api_constants.dart';
import 'package:beni_suif_api/network/api_exception.dart';
import 'package:beni_suif_api/network/api_result.dart';
import 'package:beni_suif_api/network/dio_client.dart';
import 'package:beni_suif_api/network/exception_handler.dart';
import 'package:dio/dio.dart';

class ApiService {
  ApiService._();

  static final ApiService instance = ApiService._();

  void fetchQuotes() async {
    try {
      Response response = await DioClient.getClient().get(
        ApiConstants.quotesEndpoint,
      );
      if (response.statusCode == 200) {
        // Handle the response data
        // print(response.data);
      } else {
        // Handle the error
        // print('Error: ${response.statusCode}, ${response.statusMessage}');
      }
    } catch (e) {
      // Handle the exception
      // print('Exception: $e');
    }
  }

  Future<ApiResult<LoginResponse>> login(LoginRequestBody requestBody) async {
    try {
      Response response = await DioClient.getClient().post(
        ApiConstants.loginEndpoint,
        data: requestBody.toJson(),
      );
      if (response.statusCode == 200) {
        // Handle successful login
        // print('Login successful: ${response.data}');
        return Success(LoginResponse.fromJson(response.data));
      } else {
        // Handle login error
        // print('Login failed: ${response.statusCode}, ${response.statusMessage}');
        // throw Exception('${response.statusMessage}');
        return Failure(ApiException('${response.statusMessage}'));
      }
    }on DioException catch (e) {
      // print('Exception: $e');
      // rethrow;
      print(ExceptionHandler.handleException(e));
      return Failure(ApiException(ExceptionHandler.handleException(e)));
    }
  }
}
