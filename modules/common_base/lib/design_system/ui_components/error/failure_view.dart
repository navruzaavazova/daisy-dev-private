import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:network/network.dart';

/// Branded, reusable error state: icon + title + message + actions.
///
/// The single on-brand way to render a [Failure] inline (empty body, failed
/// list, failed submission). Copy comes from [BuildContextEx.failureTitle] /
/// [failureMessage] so wording stays consistent and localized everywhere.
///
/// - [onRetry]: shows the primary "Try again" button when non-null.
/// - [onReset]: shows the secondary "Start over" action when non-null.
class FailureView extends StatelessWidget {
  const FailureView({
    super.key,
    required this.failure,
    this.onRetry,
    this.onReset,
  });

  final Failure failure;
  final VoidCallback? onRetry;
  final VoidCallback? onReset;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final locale = L10n.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 64.w,
              height: 64.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colors.textColors.textRed400.withValues(alpha: 0.12),
              ),
              child: Icon(
                _iconFor(failure),
                size: 30.w,
                color: colors.textColors.textRed400,
              ),
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            context.failureTitle(failure),
            textAlign: TextAlign.center,
            style: textStyles.body.sbBody20.copyWith(
              color: colors.textColors.textWarmBlack,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            context.failureMessage(failure),
            textAlign: TextAlign.center,
            style: textStyles.body.sfRBody14.copyWith(
              color: colors.textColors.textGrey700,
            ),
          ),
          if (onRetry != null) ...[
            SizedBox(height: 20.h),
            CustomButton(
              onPressed: onRetry,
              borderRadius: 15.r,
              // The system's primary CTA colour (matches sign-in / auth flows),
              // not the bright bgPrimary green.
              buttonColor: colors.button.bgDark200,
              height: 48.h,
              width: double.infinity,
              child: Text(
                locale.actionTryAgain,
                style: textStyles.body.mBody20.copyWith(
                  color: colors.textColors.textWhite,
                ),
              ),
            ),
          ],
          if (onReset != null) ...[
            SizedBox(height: 4.h),
            TextButton(
              onPressed: onReset,
              child: Text(
                locale.actionStartOver,
                style: textStyles.body.sfRBody14.copyWith(
                  color: colors.textColors.textGrey700,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  IconData _iconFor(Failure failure) => switch (failure) {
        NoConnectionFailure() => Icons.wifi_off_rounded,
        NetworkInfoFailure() => Icons.wifi_off_rounded,
        InvalidRefreshTokenFailure() => Icons.lock_clock_outlined,
        RateLimitFailure() => Icons.hourglass_empty_rounded,
        _ => Icons.error_outline_rounded,
      };
}
