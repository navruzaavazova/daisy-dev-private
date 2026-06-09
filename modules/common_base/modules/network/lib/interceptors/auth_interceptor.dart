import 'package:dio/dio.dart';
import 'package:tokens/tokens.dart';

class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor({
    required TokenRepository tokensRepository,
  }) : _tokensRepository = tokensRepository;

  final TokenRepository _tokensRepository;

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    var accessToken = await _tokensRepository.getAccessToken();

    if (accessToken != null && accessToken.isNotEmpty) {
      // isAccessTokenValid() returns JwtDecoder.isExpired() — true means token IS expired
      final isExpired = await _tokensRepository.isAccessTokenValid();
      if (isExpired) {
        try {
          await _tokensRepository.refreshToken();
          accessToken = await _tokensRepository.getAccessToken();
        } catch (_) {
          // Refresh failed — proceed with stale token; NetworkErrorHandler will catch 401
        }
      }

      if (accessToken != null && accessToken.isNotEmpty) {
        options.headers.addAll(_getHeaders(accessToken));
      }
    }

    super.onRequest(options, handler);
  }

  Map<String, dynamic> _getHeaders(String accessToken) {
    return {'Authorization': 'Bearer $accessToken'};
  }
}
