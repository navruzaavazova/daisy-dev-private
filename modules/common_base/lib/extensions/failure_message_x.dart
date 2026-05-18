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

  /// Pulls the most-likely-meaningful field out of the typed [ErrorDto].
  /// Preference order: explicit `detail`/`error` strings → first
  /// non-field-error → first per-field validation.
  static String? _extractFromErrorDto(ErrorDto? dto) {
    if (dto == null) return null;

    final detail = dto.detail?.trim();
    if (detail != null && detail.isNotEmpty) return detail;

    final error = dto.error?.trim();
    if (error != null && error.isNotEmpty) return error;

    final nonField = dto.nonFieldErrors?.firstWhere(
      (m) => m.trim().isNotEmpty,
      orElse: () => '',
    );
    if (nonField != null && nonField.isNotEmpty) return nonField;

    for (final list in [
      dto.email,
      dto.password,
      dto.confirmPassword,
      dto.newPassword,
      dto.firstName,
      dto.event,
    ]) {
      if (list == null) continue;
      for (final m in list) {
        final trimmed = m.trim();
        if (trimmed.isNotEmpty) return trimmed;
      }
    }
    return null;
  }
}
