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
    final accessToken = await _tokensRepository.getAccessToken();

    final isAccessTokenNotEmpty = accessToken?.isNotEmpty ?? false;

    if (accessToken != null && isAccessTokenNotEmpty) {
      options.headers.addAll(_getHeaders(accessToken));
    }
    super.onRequest(options, handler);
  }

  Map<String, dynamic> _getHeaders(String accessToken) {
    return {'Authorization': 'Bearer $accessToken'};
  }
}
