import 'dart:async';

import 'package:network/network.dart';

/// Клиент сетевого слоя, регистрируется в di и далее инжектится в нужные репозитории
abstract interface class ApiService {
  Future<T> get<T>(
    String url, {
    Map<String, dynamic>? params,
    CancelToken? cancelToken,
    Options? options,
    DataParser<T>? parser,
  });

  Future<T> post<T>(
    String url, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? params,
    Options? options,
    DataParser<T>? parser,
  });

  Future<T> postObject<T>(
    String url, {
    Object? body,
    Map<String, dynamic>? params,
    Options? options,
    DataParser<T>? parser,
  });

  Future<T> put<T>(
    String url, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? params,
    Options? options,
    DataParser<T>? parser,
  });

  Future<T> delete<T>(
    String url, {
    Options? options,
    Map<String, dynamic>? params,
    DataParser<T>? parser,
  });

  Future<T> deleteObject<T>(
    String url, {
    Options? options,
    Map<String, dynamic>? params,
    DataParser<T>? parser,
    Object? body,
  });

  Future<T> patch<T>(
    String url, {
    Map<String, dynamic>? body,
    Options? options,
    DataParser<T>? parser,
    Function(int, int)? onSendProgress,
  });

  Future<T> patchObject<T>(
    String url, {
    Object? body,
    Options? options,
    DataParser<T>? parser,
    Function(int, int)? onSendProgress,
  });
}
