import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:main/home_summary/domain/formatting.dart';
import 'package:main/home_summary/presentation/bloc/home_summary_bloc.dart';

/// The tappable greeting that opens the AI summary page.
///
/// Shared rather than duplicated: it lives in the header of both the flower
/// dashboard and the older home screen, and the interesting part is not the
/// styling but *which* greeting it shows — a rule that would rot immediately if
/// it existed in two places.
///
/// Prefers the model's warm greeting, but only while it still describes the
/// current snapshot and time of day. A stale "Good morning" at 7pm, or a
/// greeting generated against data the user has since changed, falls back to the
/// deterministic time-of-day one. That check is why this reads the bloc itself
/// instead of taking a string.
///
/// Needs a bounded width from its parent — the [FittedBox] scales the text down
/// rather than wrapping or overflowing, so wrap it in an `Expanded` inside a Row.
class AiSummaryEntry extends StatelessWidget {
  const AiSummaryEntry({
    super.key,
    required this.onTap,
    this.style,
  });

  final VoidCallback onTap;

  /// Defaults to the home header's bold display style.
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final now = DateTime.now();

    final state = context.watch<HomeSummaryBloc>().state;
    final result = state.result;
    final snapshot = state.snapshot;
    final isCurrent = result != null &&
        snapshot != null &&
        result.matches(snapshot.contentHash, timeBucketOf(now));

    final greeting = greetingLead(
      isCurrent ? result.greeting : greetingFor(now),
      now,
    );

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        // Right-anchored: it sits at the end of both screens' header rows.
        alignment: Alignment.centerRight,
        child: Text(
          greeting,
          maxLines: 1,
          style: (style ?? textStyles.heading.cDSBHead30).copyWith(
            color: colors.textColors.textBlack,
            decoration: TextDecoration.underline,
            decorationColor: colors.textColors.textBlack,
          ),
        ),
      ),
    );
  }
}
