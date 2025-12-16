import 'package:network/network.dart';

class ApiServiceImpl implements ApiService {
  ApiServiceImpl(
    this._client, {
    required NetworkInfoService networkInfo,
    required NetworkErrorHandler errorHandler,
    List<Interceptor> interceptors = const [],
  })  : _errorHandler = errorHandler,
        _networkInfo = networkInfo {
    /// Добавление интерсепторов
    _client.interceptors.insertAll(0, interceptors);
  }

  final Dio _client;

  final NetworkInfoService _networkInfo;

  final NetworkErrorHandler _errorHandler;

  ///Обёртки запросов дио
  @override
  Future<T> get<T>(
    String url, {
    Map<String, dynamic>? params,
    CancelToken? cancelToken,
    Options? options,
    DataParser<T>? parser,
  }) =>
      _request(
        () => _client.get(
          url,
          queryParameters: params,
          cancelToken: cancelToken,
          options: options,
        ),
        parser: parser,
      );

  @override
  Future<T> post<T>(
    String url, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? params,
    Options? options,
    DataParser<T>? parser,
  }) =>
      _request(
        () => _client.post(
          url,
          data: body,
          queryParameters: params,
          options: options,
        ),
        parser: parser,
      );

  @override
  Future<T> postObject<T>(
    String url, {
    Object? body,
    Map<String, dynamic>? params,
    Options? options,
    DataParser<T>? parser,
  }) =>
      _request(
        () => _client.post(
          url,
          data: body,
          queryParameters: params,
          options: options,
        ),
        parser: parser,
      );

  @override
  Future<T> put<T>(
    String url, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? params,
    Options? options,
    DataParser<T>? parser,
  }) =>
      _request(
        () => _client.put(
          url,
          data: body,
          options: options,
          queryParameters: params,
        ),
        parser: parser,
      );

  @override
  Future<T> delete<T>(
    String url, {
    Options? options,
    Map<String, dynamic>? params,
    DataParser<T>? parser,
  }) =>
      _request(
        () => _client.delete(
          url,
          options: options,
          queryParameters: params,
        ),
        parser: parser,
      );

  @override
  Future<T> deleteObject<T>(
    String url, {
    Options? options,
    Map<String, dynamic>? params,
    DataParser<T>? parser,
    Object? body,
  }) =>
      _request(
        () => _client.delete(
          url,
          options: options,
          queryParameters: params,
          data: body,
        ),
        parser: parser,
      );

  @override
  Future<T> patch<T>(
    String url, {
    Map<String, dynamic>? body,
    Options? options,
    DataParser<T>? parser,
    Function(int, int)? onSendProgress,
  }) =>
      _request(
        () => _client.patch(
          url,
          data: body,
          options: options,
          onSendProgress: onSendProgress,
        ),
        parser: parser,
      );

  @override
  Future<T> patchObject<T>(
    String url, {
    Object? body,
    Options? options,
    DataParser<T>? parser,
    Function(int, int)? onSendProgress,
  }) =>
      _request(
        () => _client.patch(
          url,
          data: body,
          options: options,
          onSendProgress: onSendProgress,
        ),
        parser: parser,
      );

  Future<T> _request<T>(
    Future<Response> Function() request, {
    required DataParser<T>? parser,
  }) async {
    return _errorHandler.tryCall<T>(() async {
      if (await _networkInfo.isConnected) {
        final response = await request();
        final data = response.data;
        if (parser != null) return parser.parse(data);
        return data;
      } else {
        throw const NoConnectionError();
      }
    });
  }
}
