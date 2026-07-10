import 'package:dio/dio.dart';
import 'package:tokens/tokens.dart';

/// Только подставляет access token. Обновление токенов — реактивное:
/// на 401 NetworkErrorHandler делает refresh и повторяет запрос.
class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required TokenRepository tokensRepository,
  }) : _tokensRepository = tokensRepository;

  final TokenRepository _tokensRepository;

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final accessToken = await _tokensRepository.getAccessToken();

    if (accessToken != null && accessToken.isNotEmpty) {
      options.headers.addAll(_getHeaders(accessToken));
    }

    super.onRequest(options, handler);
  }

  Map<String, dynamic> _getHeaders(String accessToken) {
    return {'Authorization': 'Bearer $accessToken'};
  }
}
