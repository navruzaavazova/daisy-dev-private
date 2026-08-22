import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:network/network.dart';

extension BuildContextEx on BuildContext {
  DaisyThemeExtension get themes =>
      Theme.of(this).extension<DaisyThemeExtension>() ?? greenThemeExtension;

  /// Localized, user-facing message for a [Failure].
  ///
  /// The single source of truth for error copy. Exhaustive over the sealed
  /// [Failure] hierarchy, so a new failure type won't compile until it is
  /// given a message. Prefer this over the context-less `toUserMessage()`
  /// whenever a [BuildContext] is available.
  String failureMessage(Failure failure) {
    final l10n = L10n.of(this);
    switch (failure) {
      case NoConnectionFailure():
        return l10n.errorOfflineMessage;
      case ServerFailure():
        final serverMessage = failure.errorDto?.message?.trim();
        if (serverMessage != null && serverMessage.isNotEmpty) {
          return serverMessage;
        }
        if (failure.statusCode >= 500) return l10n.errorServerMessage;
        if (failure.statusCode == 401) return l10n.errorSessionMessage;
        if (failure.statusCode == 403) return l10n.errorForbiddenMessage;
        if (failure.statusCode == 404) return l10n.errorNotFoundMessage;
        return failure.message.trim().isNotEmpty
            ? failure.message
            : l10n.errorGenericMessage;
      case RateLimitFailure():
        // Копия бэка точнее нашей: он знает, какой именно лимит исчерпан.
        final serverMessage = failure.errorDto?.message?.trim();
        if (serverMessage != null && serverMessage.isNotEmpty) {
          return serverMessage;
        }
        return l10n.errorRateLimitMessage;
      case NetworkInfoFailure():
        return l10n.errorGenericMessage;
      case ParseFailure():
        return l10n.errorParseMessage;
      case RetryMaxAttemptsFailure():
        return l10n.errorTimeoutMessage;
      case InvalidRefreshTokenFailure():
        return l10n.errorSessionMessage;
      case CustomFailure():
        // Callers pass their own copy; fall back if it's empty.
        return failure.message.trim().isNotEmpty
            ? failure.message
            : l10n.errorGenericMessage;
      case UnhandledFailure():
        return l10n.errorGenericMessage;
    }
  }

  /// Localized short heading for a [Failure], for use above [failureMessage]
  /// in a full error state (e.g. [FailureView]).
  String failureTitle(Failure failure) {
    final l10n = L10n.of(this);
    return switch (failure) {
      NoConnectionFailure() => l10n.errorOfflineTitle,
      NetworkInfoFailure() => l10n.errorOfflineTitle,
      RateLimitFailure() => l10n.errorRateLimitTitle,
      InvalidRefreshTokenFailure() => l10n.errorSessionTitle,
      ServerFailure(:final statusCode) when statusCode == 401 =>
        l10n.errorSessionTitle,
      _ => l10n.errorGenericTitle,
    };
  }

  ScaffoldFeatureController<SnackBar, SnackBarClosedReason>
      showFailureSnackBar(
    Failure failure, {
    Duration duration = const Duration(seconds: 4),
    SnackBarAction? action,
  }) {
    final colors = themes.colors;
    return ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        backgroundColor: colors.textColors.textRed400,
        behavior: SnackBarBehavior.floating,
        duration: duration,
        content: Text(
          failureMessage(failure),
          style: TextStyle(color: colors.textColors.textWhite),
        ),
        action: action,
      ),
    );
  }
}
