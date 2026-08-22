import 'package:equatable/equatable.dart';
import 'package:network/network.dart';

/// Base type for every recoverable error surfaced to the app.
///
/// `sealed` so the set of failures is closed and known at compile time: an
/// exhaustive `switch` over a [Failure] (e.g. `FailureMessageX.toUserMessage`)
/// won't compile until every subtype is handled. Add a new subtype here and the
/// compiler forces you to give it a user-facing message.
sealed class Failure extends Equatable {
  const Failure({required this.message});

  final String message;

  @override
  List<Object?> get props => [message];
}

sealed class NetworkFailure extends Failure {
  const NetworkFailure({
    super.message = 'Network error',
    required this.statusCode,
  });

  final int statusCode;

  @override
  List<Object?> get props => [
        statusCode,
        message,
      ];
}

class ServerFailure extends NetworkFailure {
  const ServerFailure({
    super.message = 'Server error',
    required super.statusCode,
    this.errorDto,
  });
  final ErrorDetailDto? errorDto;

  @override
  List<Object?> get props => [
        statusCode,
        message,
        errorDto,
      ];
}

/// HTTP 429 — сервер отказал по лимиту, а не по ошибке в запросе.
///
/// Отдельный тип, а не [ServerFailure] со статусом 429: «исчерпан лимит» —
/// это штатный ответ, и реагировать на него надо иначе, чем на 4xx-ошибки
/// валидации (предложить подписку либо подождать), поэтому вызывающему коду
/// нужно уметь отличить его по типу, не сверяя числа.
class RateLimitFailure extends NetworkFailure {
  const RateLimitFailure({
    super.message = 'Rate limit reached',
    this.retryAfter,
    this.errorDto,
  }) : super(statusCode: 429);

  /// Из заголовка `Retry-After`, когда сервер его прислал. Null — сервер не
  /// сказал, когда лимит отпустит.
  final Duration? retryAfter;

  /// Разобранное тело ответа: у бэка своя копия про исчерпанный лимит, и она
  /// точнее нашей общей.
  final ErrorDetailDto? errorDto;

  @override
  List<Object?> get props => [statusCode, message, retryAfter, errorDto];
}

class NetworkInfoFailure extends NetworkFailure {
  const NetworkInfoFailure({
    super.message = 'Network info error',
    required super.statusCode,
  });
}

class NoConnectionFailure extends Failure {
  const NoConnectionFailure({
    super.message = 'No Connection',
  });
}

class ParseFailure extends Failure {
  const ParseFailure({
    super.message = 'Response parse failure',
  });
}

class RetryMaxAttemptsFailure extends Failure {
  const RetryMaxAttemptsFailure({
    super.message = 'Retry max attempts reached',
  });
}

class CustomFailure extends Failure {
  const CustomFailure({
    required String title,
  }) : super(message: title);
}

class InvalidRefreshTokenFailure extends Failure {
  const InvalidRefreshTokenFailure() : super(message: 'InvalidRefreshTokenFailure');
}

/// Fallback for anything not mapped to a more specific [Failure].
///
/// Extends [Failure] so it flows through the same pipeline as every other
/// failure — `on Failure catch`, `toUserMessage()`, and Equatable — instead of
/// being an untyped outlier. Carries the original [error]/[stackTrace] for
/// crash reporting.
class UnhandledFailure extends Failure {
  const UnhandledFailure(this.error, this.stackTrace) : super(message: 'Something went wrong.');

  final StackTrace stackTrace;
  final Object error;

  @override
  List<Object?> get props => [error, stackTrace, message];
}
