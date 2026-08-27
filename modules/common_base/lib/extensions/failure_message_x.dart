import 'package:network/network.dart';

/// Translates a [Failure] into a user-facing string.
///
/// One central place for "what do we say when X breaks" so screens stop
/// hand-rolling messages. Pair with `BuildContextEx.showFailureSnackBar` for
/// consistent rendering.
///
/// Because [Failure] is `sealed`, the `switch` below is exhaustive: adding a new
/// failure subtype is a compile error here until it is given a message — there
/// is no silent catch-all fallback.
extension FailureMessageX on Failure {
  String toUserMessage() {
    final self = this;
    return switch (self) {
      NoConnectionFailure() =>
        'No internet connection. Check your network and try again.',
      ServerFailure() => _serverMessage(self),
      NetworkInfoFailure() => 'Network error. Try again.',
      RateLimitFailure() => _extractFromErrorDto(self.errorDto) ??
          "You've hit the limit for now. Please try again later.",
      ParseFailure() => 'Something went wrong reading the response.',
      RetryMaxAttemptsFailure() =>
        "We couldn't reach the server after several tries.",
      InvalidRefreshTokenFailure() => 'Your session expired. Sign in again.',
      // Callers pass their own copy via CustomFailure; fall back if it's empty.
      CustomFailure() =>
        self.message.trim().isNotEmpty ? self.message : 'Something went wrong.',
      UnhandledFailure() => 'Something went wrong.',
    };
  }

  /// Maps a [ServerFailure] to copy, preferring the server's own message, then
  /// falling back to status-code-specific text.
  static String _serverMessage(ServerFailure failure) {
    final fromDto = _extractFromErrorDto(failure.errorDto);
    if (fromDto != null) return fromDto;
    if (failure.statusCode >= 500) {
      return "Server is having trouble. We'll try again in a moment.";
    }
    if (failure.statusCode == 401) return 'Your session expired. Sign in again.';
    if (failure.statusCode == 403) return "You don't have access to this.";
    if (failure.statusCode == 404) return 'That data is no longer available.';
    return failure.message.trim().isNotEmpty
        ? failure.message
        : 'Something went wrong.';
  }

  /// Pulls the user-facing message from the typed [ErrorDetailDto].
  static String? _extractFromErrorDto(ErrorDetailDto? dto) {
    final message = dto?.message?.trim();
    return message != null && message.isNotEmpty ? message : null;
  }
}
