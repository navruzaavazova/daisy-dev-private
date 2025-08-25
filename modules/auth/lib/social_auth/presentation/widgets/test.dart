import 'dart:async';
import 'package:dio/dio.dart';

class AuthApi {
  final Dio _dio;

  AuthApi({
    required String baseUrl,
    Map<String, dynamic>? defaultHeaders,
    Duration connectTimeout = const Duration(seconds: 10),
    Duration receiveTimeout = const Duration(seconds: 20),
  }) : _dio = Dio(BaseOptions(
          baseUrl: baseUrl,
          connectTimeout: connectTimeout,
          receiveTimeout: receiveTimeout,
          headers: {
            'Content-Type': 'application/json',
            if (defaultHeaders != null) ...defaultHeaders,
          },
        ));

  /// Обмениваем serverAuthCode на сервере
  Future<Map<String, dynamic>> exchangeServerCode(String code,
      {Map<String, dynamic>? extraHeaders}) async {
    try {
      final res = await _dio.post(
        'https://daisyai.jprq.site/api/v1/accounts/auth/google/authorization-token/',
        data: {'code': code},
        options: Options(headers: extraHeaders),
      );
      return (res.data as Map).cast<String, dynamic>();
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      final body = e.response?.data;
      throw Exception(
          'Exchange failed (${status ?? 'no-status'}): ${body ?? e.message}');
    }
  }
}
