import 'package:dio/dio.dart';
import 'package:network/network.dart';
import 'package:talker/talker.dart';
import 'package:tokens/tokens.dart';

class NetworkErrorHandlerImpl implements NetworkErrorHandler {
  const NetworkErrorHandlerImpl(
    this._tokenRepository,
    this._talker,
  );

  final TokenRepository _tokenRepository;
  final Talker _talker;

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
      return switch (e) {
        NoConnectionError() => throw const NoConnectionFailure(),
        ParseError() => throw const ParseFailure(),
      };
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
        await _tokenRepository.refreshToken();
        return await _tryCall(call, false);
      }
      // /// TODO: надо исправить!
      // String message;
      // if (statusCode >= 502 && statusCode <= 526 ) {
      //   message = '500';
      // } else {
      //   message = errorMessage?.error ?? '';
      // }

      throw ServerFailure(
        message: errorMessage?.error ?? '',
        statusCode: statusCode,
        errorDto: errorMessage,
      );
    } catch (e, s) {
      _talker.error(e, s);
      throw UnhandledFailure(e, s);
    }
  }
}
