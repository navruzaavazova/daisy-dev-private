import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:main/home/presentation/router/home_router.dart';
import 'package:main/home_summary/domain/formatting.dart';
import 'package:main/home_summary/domain/models/home_summary_result.dart';
import 'package:main/home_summary/domain/models/snapshot_item.dart';
import 'package:main/home_summary/domain/models/summary_snapshot.dart';
import 'package:main/home_summary/domain/summary_sentence.dart';
import 'package:main/home_summary/presentation/bloc/home_summary_bloc.dart';

/// The home greeting and summary, rendered as one flowing sentence.
///
/// Records appear inline as bold, icon-prefixed phrases you can tap — the same
/// composition the screen has always used, now driven by real data instead of
/// hardcoded copy.
///
/// Two-pass by design: the deterministic sentence paints immediately and is
/// complete on its own; the model's phrasing replaces it once it lands. If the
/// model is unavailable, offline, describing a stale snapshot, or buried an
/// overdue item, the deterministic sentence simply stays.
class HomeSummaryWidget extends StatelessWidget {
  const HomeSummaryWidget({
    super.key,
    required this.router,
    required this.profileName,
    required this.profilePhoto,
  });

  final HomeRouter router;
  final String profileName;
  final String profilePhoto;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<HomeSummaryBloc>().state;
    final snapshot = state.snapshot;
    final now = DateTime.now();
    final textStyle = context.themes.textStyles;

    final result = state.result;
    final aiIsCurrent = result != null && snapshot != null && result.matches(snapshot.contentHash, timeBucketOf(now));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Greeting(
          greeting: greetingLead(
            aiIsCurrent ? result.greeting : greetingFor(now),
            now,
          ),
          profileName: profileName,
          profilePhoto: profilePhoto,
          onAvatarTap: () => router.navigateToAccount(context),
        ),
        SizedBox(height: 10.h),
        if (snapshot == null && state.status.isLoading)
          Text(
            'Catching up on your day…',
            style: textStyle.body.sfRBody16.copyWith(
              color: context.themes.colors.textColors.textGrey700,
            ),
          )
        else
          _Sentence(
            segments: sentenceFor(
              snapshot: snapshot,
              result: aiIsCurrent ? result : null,
              now: now,
              isFirstRun: state.isFirstRun,
            ),
            snapshot: snapshot,
            onOpen: (segment) => _open(context, segment),
          ),
      ],
    );
  }

  void _open(BuildContext context, SummarySegment segment) {
    switch (segment.nav) {
      case NavTargetKind.eventDetail:
        final id = segment.recordId;
        if (id != null) router.navigateToEventDetail(context, id);
      case NavTargetKind.workList:
        router.navigateToWork(context);
      case NavTargetKind.healthDashboard:
        router.navigateToHealth(context: context, isNewUser: false);
      case NavTargetKind.personDetail:
        final id = segment.recordId;
        final name = segment.subtitle;
        if (id != null && name != null) {
          router.navigateToPersonDetail(context, personId: id, title: name);
        }
      case NavTargetKind.none:
        break;
    }
  }
}

class _Greeting extends StatelessWidget {
  const _Greeting({
    required this.greeting,
    required this.profileName,
    required this.profilePhoto,
    required this.onAvatarTap,
  });

  final String greeting;
  final String profileName;
  final String profilePhoto;
  final VoidCallback onAvatarTap;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;

    return RichText(
      text: TextSpan(
        style: textStyle.body.cDRBody20,
        children: [
          // The model is instructed never to include the name — home renders it
          // alongside the avatar, and duplicating it would read badly.
          TextSpan(text: '$greeting, '),
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: CustomAvatar(
              size: 24.h,
              imageUrl: profilePhoto,
              onTap: onAvatarTap,
              // Внутри строки текста круг вокруг эмодзи лишний, а само эмодзи
              // без фона крупнее и садится в строку ровнее.
              showPlaceholderBackground: false,
            ),
          ),
          const TextSpan(text: ' '),
          TextSpan(text: profileName, style: textStyle.body.cDSBBody20),
        ],
      ),
    );
  }
}

/// Renders the segments as one `RichText`.
///
/// Record phrases become an inline icon plus a bold, tappable span. Tappability
/// is re-validated against the *current* snapshot, so a phrase naming a record
/// that has since been deleted degrades to ordinary words rather than
/// deep-linking into a 404.
class _Sentence extends StatelessWidget {
  const _Sentence({
    required this.segments,
    required this.snapshot,
    required this.onOpen,
  });

  final List<SummarySegment> segments;
  final SummarySnapshot? snapshot;
  final void Function(SummarySegment segment) onOpen;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles;

    final body = textStyle.body.cDRBody20;

    return RichText(
      text: TextSpan(
        style: body,
        children: [
          for (final segment in segments)
            if (!segment.isRecord)
              TextSpan(text: segment.text)
            else ...[
              WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: Padding(
                  padding: EdgeInsets.only(right: 4.w),
                  child: _iconFor(segment).svg(width: 20.w, height: 20.h),
                ),
              ),
              WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: GestureDetector(
                  onTap: _isOpenable(segment) ? () => onOpen(segment) : null,
                  child: Text(
                    // Titles are user-authored and can run long; a sentence
                    // cannot carry a paragraph in bold.
                    shortLabel(segment.text),
                    style: textStyle.body.cDSBBody20.copyWith(
                      color: segment.urgency == SnapUrgency.overdue
                          ? colors.textColors.textBlack
                          : colors.textColors.textWarmBlack,
                    ),
                  ),
                ),
              ),
            ],
        ],
      ),
    );
  }

  /// A phrase is only tappable if its record still exists in the snapshot we
  /// are rendering. `workList` and `healthDashboard` open a screen, not a
  /// record, so they are always openable.
  bool _isOpenable(SummarySegment segment) {
    switch (segment.nav) {
      case NavTargetKind.workList:
      case NavTargetKind.healthDashboard:
        return true;
      case NavTargetKind.eventDetail:
      case NavTargetKind.personDetail:
        final id = segment.recordId;
        if (id == null) return false;
        if (segment.nav == NavTargetKind.personDetail && segment.subtitle == null) {
          return false;
        }
        return snapshot?.items.any((item) => item.recordId == id) ?? false;
      case NavTargetKind.none:
        return false;
    }
  }

  /// Urgency wins over kind: an overdue or imminent item shows the clock, so
  /// time pressure reads at a glance without a chip.
  SvgGenImage _iconFor(SummarySegment segment) {
    final icons = Assets.icons;
    if (segment.urgency.isUrgent) return icons.dashClock;

    return switch (segment.kind) {
      SnapItemKind.task => icons.dashTodo,
      SnapItemKind.contact => icons.dashUsers,
      SnapItemKind.metric => icons.dashHeart,
      SnapItemKind.event || null => icons.dashTime,
    };
  }
}
