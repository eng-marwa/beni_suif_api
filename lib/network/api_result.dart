import 'package:beni_suif_api/network/api_exception.dart';

sealed class ApiResult<T> {}

class Success<T> extends ApiResult<T> {
  final T? data;

  new(this.data);
}

class Failure<T> extends ApiResult<T> {
  final ApiException exception;

  new(this.exception);
}
