import 'package:network/network.dart';

/// Translates a [Failure] into a user-facing string.
///
/// One central place for "what do we say when X breaks" so screens stop
/// hand-rolling messages. Pair with `BuildContextEx.showFailureSnackBar` for
/// consistent rendering.
extension FailureMessageX on Failure {
  String toUserMessage() {
    final self = this;
    if (self is NoConnectionFailure) {
      return 'No internet connection. Check your network and try again.';
    }
    if (self is ServerFailure) {
      final fromDto = _extractFromErrorDto(self.errorDto);
      if (fromDto != null) return fromDto;
      if (self.statusCode >= 500) {
        return "Server is having trouble. We'll try again in a moment.";
      }
      if (self.statusCode == 401) return 'Your session expired. Sign in again.';
      if (self.statusCode == 403) return "You don't have access to this.";
      if (self.statusCode == 404) return 'That data is no longer available.';
      return self.message;
    }
    if (self is NetworkInfoFailure) {
      return 'Network error. Try again.';
    }
    if (self is ParseFailure) {
      return "Something went wrong reading the response.";
    }
    if (self is RetryMaxAttemptsFailure) {
      return "We couldn't reach the server after several tries.";
    }
    if (self is InvalidRefreshTokenFailure) {
      return 'Your session expired. Sign in again.';
    }
    // Custom / unknown
    return self.message.isNotEmpty ? self.message : 'Something went wrong.';
  }

  /// Pulls the user-facing message from the typed [ErrorDetailDto].
  static String? _extractFromErrorDto(ErrorDetailDto? dto) {
    final message = dto?.message?.trim();
    return message != null && message.isNotEmpty ? message : null;
  }
}
