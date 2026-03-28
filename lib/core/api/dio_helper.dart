import 'package:dio/dio.dart';

class DioHelper {
  DioHelper(this._dio);

  final Dio _dio;

  Dio get dio => _dio;

  void setToken(String token) {
    _dio.options.headers['Authorization'] = 'Bearer $token';
  }

  void clearToken() {
    _dio.options.headers.remove('Authorization');
  }
}
