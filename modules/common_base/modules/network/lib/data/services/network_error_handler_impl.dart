import 'package:network/network.dart';
import 'package:talker/talker.dart';
import 'package:tokens/tokens.dart';

class NetworkErrorHandlerImpl implements NetworkErrorHandler {
  const NetworkErrorHandlerImpl(
    this._tokenRepository,
    this._talker,
    this._crashReporter,
  );

  final TokenRepository _tokenRepository;
  final Talker _talker;
  final CrashReporter _crashReporter;

  @override
  Future<T> tryCall<T>(Future<T> Function() call) => _tryCall(call, true);

  Future<T> _tryCall<T>(
    Future<T> Function() call,
    bool isTryToRefreshToken,
  ) async {
    try {
      return await call();
    } on ExtendedError catch (e, s) {
      _talker.error(e, s);
      switch (e) {
        case NoConnectionError():
          // Being offline is expected and self-resolving — not worth reporting.
          throw const NoConnectionFailure();
        case ParseError():
          // A parse failure means the client/response contract broke: report it.
          _crashReporter.recordNonFatal(e, s, reason: 'Response parse failure');
          throw const ParseFailure();
      }
    } on DioException catch (e, s) {
      _talker.error(e, s);

      final statusCode = e.response?.statusCode;

      ErrorDto? errorMessage;
      try {
        if (e.response?.data is Map<String, dynamic>) {
          errorMessage = ErrorDto.fromJson(e.response!.data);
        }
      } catch (_) {
        _talker.warning('ErrorDto parsing failed for status code $statusCode');
      }

      if (statusCode == null) throw NoConnectionFailure();

      if (statusCode == 401 && isTryToRefreshToken) {
        try {
          await _tokenRepository.refreshToken();
        } on InvalidRefreshTokenFailure {
          // refresh отвергнут — второе мнение: жив ли refresh-токен вообще.
          final isSessionAlive = await _tokenRepository.verifyToken();

          // verify тоже 401: сессия точно мертва, storage уже очищен —
          // наверх уходит «Session expired».
          if (!isSessionAlive) rethrow;

          // verify OK — транзиентный сбой refresh, юзера не разлогиниваем,
          // отдаём обычную ошибку исходного запроса.
          throw ServerFailure(
            message: errorMessage?.error?.message ?? '',
            statusCode: statusCode,
            errorDto: errorMessage?.error,
          );
        }

        // refresh успешен — повторяем исходный запрос с новым access.
        return await _tryCall(call, false);
      }

      // Исчерпанный лимит — штатный ответ, а не сбой: отдаём отдельным типом,
      // чтобы вызывающий не разбирал статус-коды сам. Ловится здесь, а не у
      // конкретной ручки, так что работает для любого запроса.
      if (statusCode == 429) {
        throw RateLimitFailure(
          message: errorMessage?.error?.message ?? '',
          retryAfter: _retryAfter(e.response?.headers.value('retry-after')),
          errorDto: errorMessage?.error,
        );
      }

      // Report server-side faults (5xx). Expected client errors (4xx —
      // validation, auth) are surfaced to the user, not tracked as incidents.
      if (statusCode >= 500) {
        _crashReporter.recordNonFatal(e, s, reason: 'Server error $statusCode');
      }

      throw ServerFailure(
        message: errorMessage?.error?.message ?? '',
        statusCode: statusCode,
        errorDto: errorMessage?.error,
      );
    } on Failure catch (_) {
      rethrow;
    } catch (e, s) {
      _talker.error(e, s);
      _crashReporter.recordNonFatal(e, s, reason: 'Unhandled error');
      throw UnhandledFailure(e, s);
    }
  }

  /// `Retry-After` приходит либо числом секунд, либо HTTP-датой. Разбираем
  /// только секунды — дату сервер шлёт редко, а неверно понятый срок хуже
  /// отсутствующего.
  static Duration? _retryAfter(String? header) {
    final seconds = int.tryParse(header?.trim() ?? '');
    if (seconds == null || seconds < 0) return null;
    return Duration(seconds: seconds);
  }
}
