import 'package:dio/dio.dart';
import 'package:tokens/tokens.dart';

/// Подставляет access token и проактивно обновляет его, если он истёк:
/// юзер не видит 401 — access тихо ротируется перед запросом.
/// Реактивная ветка (401 → refresh → retry в NetworkErrorHandler) остаётся
/// как fallback на случай неудачного проактивного refresh или отзыва токена
/// на бэке раньше exp.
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
    await _refreshIfAccessExpired();

    final accessToken = await _tokensRepository.getAccessToken();

    if (accessToken != null && accessToken.isNotEmpty) {
      options.headers.addAll(_getHeaders(accessToken));
    }

    super.onRequest(options, handler);
  }

  /// Best-effort: access истёк, refresh ещё жив → обновляем пару до запроса.
  /// Refresh идёт через чистый Dio (без этого интерцептора) — цикла нет, а
  /// single-flight в TokenRepository схлопывает параллельные вызовы в один.
  Future<void> _refreshIfAccessExpired() async {
    try {
      if (await _tokensRepository.isAccessTokenValid()) return;
      if (!await _tokensRepository.isRefreshTokenValid()) return;

      await _tokensRepository.refreshToken();
    } catch (_) {
      // Запрос не блокируем: уйдёт со старым access, 401 подхватит
      // реактивная ветка NetworkErrorHandler.
    }
  }

  Map<String, dynamic> _getHeaders(String accessToken) {
    return {'Authorization': 'Bearer $accessToken'};
  }
}
