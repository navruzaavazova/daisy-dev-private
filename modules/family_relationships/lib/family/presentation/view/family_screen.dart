import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class FamilyScreen extends StatelessWidget {
  const FamilyScreen({super.key, required this.router});

  final FamilyRouter router;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final locale = context.familyLocale;

    return Scaffold(
      backgroundColor: colors.bgColors.bgWeak50,
      appBar: MainTopBar(
        title: locale.family,
        onBackPressed: () => router.navigateToBack(context),
        icon: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => router.navigateToProfile(context),
          child: Padding(
            padding: EdgeInsets.all(15.r),
            child: Icon(
              Icons.groups_2_outlined,
              size: 22.sp,
              color: const Color(0xff7B61FF),
            ),
          ),
        ),
      ),
      body: DiScopeWidget<FamilyDiModule>(
        module: const FamilyDiModule(),
        builder: (context, module) => BlocProvider<DashboardBloc>(
          create: (_) => module.get<DashboardBloc>()..add(const LoadDashboardEvent()),
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 0.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SectionTitle(locale.activityLevel),
                SizedBox(height: 16.h),
                const _ActivityCard(),
                SizedBox(height: 16.h),
                _MeetupCard(
                  onPlanTap: () => router.navigateToPlanMeetUp(context),
                ),
                SizedBox(height: 26.h),
                _SectionHeader(
                  title: locale.relationships,
                ),
                SizedBox(height: 16.h),
                _RelationshipsSection(
                  onGroupTap: (id, name) => router.navigateToCategoryDetail(
                    context: context,
                    groupId: id,
                    title: name,
                  ),
                ),
                SizedBox(height: 26.h),
                _SectionHeader(
                  title: locale.upcomingEvents,
                  action: locale.seeAll,
                  onActionTap: () => router.navigateToEventsList(context),
                ),
                SizedBox(height: 16.h),
                _UpcomingEventsSection(
                  onEventTap: (id) => router.navigateToEventDetail(
                    context: context,
                    eventId: id,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Large bold section title (e.g. "Activity Level").
class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    return Text(
      text,
      style: context.themes.textStyles.body.cDSBBody30.copyWith(
        fontSize: 30.sp,
        color: colors.textColors.textStaticBlack,
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    this.action,
    this.onActionTap,
  });

  final String title;
  final String? action;
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(child: _SectionTitle(title)),
        if (action != null)
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onActionTap,
            child: Padding(
              padding: EdgeInsets.only(bottom: 8.h),
              child: Text(
                action ?? '',
                style: textStyles.body.rBody14.copyWith(
                  color: colors.textColors.textGrey700,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// White rounded card used across the screen.
class _Card extends StatelessWidget {
  const _Card({required this.child, this.padding});

  final Widget child;
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    return Container(
      width: double.infinity,
      padding: padding ?? EdgeInsets.all(18.r),
      decoration: BoxDecoration(
        color: colors.bgColors.bgWhite,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: colors.containerColors.strokeSoftBorder),
      ),
      child: child,
    );
  }
}

/// Weekly activity chart, driven by [DashboardBloc]. A two-tone bar per day
/// (light = target, saturated = actual) plus a week navigator that shifts the
/// range and refetches.
class _ActivityCard extends StatelessWidget {
  const _ActivityCard();

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final locale = context.familyLocale;
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        final bloc = context.read<DashboardBloc>();
        final activity = state.data?.activity ?? const <ActivityDay>[];
        return _Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          locale.activity,
                          style: textStyles.body.sfMBody16.copyWith(
                            color: colors.textColors.textStrong950,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          locale.weekly,
                          style: textStyles.body.sfRBody14.copyWith(
                            color: colors.textColors.textSoft400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _WeekNavigator(
                    label: _weekLabel(state.weekStart),
                    onPrev: () => bloc.add(const ShiftDashboardWeekEvent(-1)),
                    onNext:
                        state.canGoNext ? () => bloc.add(const ShiftDashboardWeekEvent(1)) : null,
                  ),
                ],
              ),
              SizedBox(height: 22.h),
              if (state.isInitialLoading)
                SizedBox(
                  height: 180.h,
                  child: const Center(
                    child: ExcludeSemantics(child: CircularProgressIndicator()),
                  ),
                )
              else if (activity.isEmpty)
                SizedBox(
                  height: 180.h,
                  child: Center(
                    child: Text(
                      locale.noActivityThisWeek,
                      style: textStyles.body.rBody14.copyWith(
                        color: colors.textColors.textGrey700,
                      ),
                    ),
                  ),
                )
              else
                _ActivityChart(activity: activity),
            ],
          ),
        );
      },
    );
  }
}

String _weekLabel(DateTime weekStart) {
  final end = weekStart.add(const Duration(days: 6));
  final start = DateFormat('MMM d').format(weekStart);
  return weekStart.month == end.month
      ? '$start - ${end.day}'
      : '$start - ${DateFormat('MMM d').format(end)}';
}

class _WeekNavigator extends StatelessWidget {
  const _WeekNavigator({
    required this.label,
    required this.onPrev,
    this.onNext,
  });

  final String label;
  final VoidCallback onPrev;

  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _arrow(context, Icons.chevron_left, onPrev),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 6.w),
          child: Text(
            label,
            style: textStyles.body.sfMBody10.copyWith(
              color: colors.textColors.textGrey500,
              fontSize: 12.sp
            ),
          ),
        ),
        _arrow(context, Icons.chevron_right, onNext),
      ],
    );
  }

  Widget _arrow(BuildContext context, IconData icon, VoidCallback? onTap) {
    final colors = context.themes.colors;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Icon(
        icon,
        size: 22.sp,
        color: onTap == null
            ? colors.textColors.textGrey700.withValues(alpha: 0.3)
            : colors.textColors.textStaticBlack,
      ),
    );
  }
}

class _ActivityChart extends StatelessWidget {
  const _ActivityChart({required this.activity});

  final List<ActivityDay> activity;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;

    // Normalise bar heights against the week's peak (target or actual).
    var maxVal = 0.0;
    for (final d in activity) {
      if (d.target > maxVal) maxVal = d.target;
      if (d.actual > maxVal) maxVal = d.actual;
    }
    final denom = maxVal <= 0 ? 1.0 : maxVal;

    return Column(
      children: [
        SizedBox(
          height: 150.h,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: activity
                .map(
                  (day) => _ActivityBar(
                    targetFactor: day.target / denom,
                    actualFactor: day.actual / denom,
                  ),
                )
                .toList(),
          ),
        ),
        SizedBox(height: 10.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: activity
              .map(
                (day) => SizedBox(
                  width: 34.w,
                  child: Column(
                    children: [
                      Text(
                        day.weekdayCompact,
                        textAlign: TextAlign.center,
                        style: textStyles.body.sfRBody11.copyWith(
                          color: colors.textColors.textSub600,
                          fontSize: 10.sp
                        ),
                      ),
                      Text(
                        '${day.dateCompact}',
                        textAlign: TextAlign.center,
                        style: textStyles.body.sfSBBody12.copyWith(
                          color: colors.textColors.textGrey500,
                           fontSize: 10.sp
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}

class _ActivityBar extends StatelessWidget {
  const _ActivityBar({required this.targetFactor, required this.actualFactor});

  final double targetFactor;
  final double actualFactor;

  @override
  Widget build(BuildContext context) {
    final base = context.themes.colors.containerColors.lavender;
    return SizedBox(
      width: 34.w,
      height: 150.h,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          FractionallySizedBox(
            heightFactor: targetFactor.clamp(0.0, 1.0),
            child: Container(
              decoration: BoxDecoration(
                color: base.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
          ),
          FractionallySizedBox(
            heightFactor: actualFactor.clamp(0.0, 1.0),
            child: Container(
              decoration: BoxDecoration(
                color: base,
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MeetupCard extends StatelessWidget {
  const _MeetupCard({required this.onPlanTap});

  final VoidCallback onPlanTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final locale = context.familyLocale;
    return GestureDetector(
      onTap: onPlanTap,
      child: _Card(
        padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 16.h),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    locale.meetup,
                    style: textStyles.body.sfSBBody16.copyWith(
                      color: colors.textColors.textStrong950,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    locale.meetupDescription,
                    style: textStyles.body.rBody12.copyWith(
                      color: colors.textColors.textGrey700,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 12.w),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  locale.planMeetup,
                  style: textStyles.body.sfLBody14.copyWith(
                    color: colors.textColors.textSub600,
                  ),
                ),
                SizedBox(width: 4.w),
                Icon(
                  Icons.chevron_right,
                  size: 16.sp,
                  color: colors.textColors.textSub600,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RelationshipsSection extends StatelessWidget {
  const _RelationshipsSection({required this.onGroupTap});
  final void Function(int id, String name) onGroupTap;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        if (state.isInitialLoading) {
          return SizedBox(
            height: 344.h,
            child: const Center(
              child: ExcludeSemantics(child: CircularProgressIndicator()),
            ),
          );
        }
        if (state.hasError) {
          return _GridMessage(
            text: context.familyLocale.couldNotLoadRelationships,
            onRetry: () => context.read<DashboardBloc>().add(const LoadDashboardEvent()),
          );
        }
        final relationships = state.data?.relationships ?? const [];
        if (relationships.isEmpty) {
          return _GridMessage(text: context.familyLocale.noRelationshipGroups);
        }
        return _RelationshipsGrid(
          relationships: relationships,
          onGroupTap: onGroupTap,
        );
      },
    );
  }
}

/// Design-system SVG icon + card colour for a group. Maps by name where we
/// recognise it, otherwise cycles both the palette and the icon set so cards
/// stay visually distinct.
class _GroupStyle {
  const _GroupStyle(this.color, this.icon);

  final Color color;
  final SvgGenImage icon;
}

_GroupStyle _styleFor(BuildContext context, String name, int index) {
  final container = context.themes.colors.containerColors;
  final palette = [
    container.lavender,
    container.sage,
    container.sky,
    container.olive,
  ];
  final color = palette[index % palette.length];

  final icons = Assets.icons;
  final n = name.toLowerCase();
  SvgGenImage icon;
  if (n.contains('family')) {
    icon = icons.icFamily;
  } else if (n.contains('parent')) {
    icon = icons.icParents;
  } else if (n.contains('friend')) {
    // Asset filename is misspelled `ic_firends.svg`, so the getter is icFirends.
    icon = icons.icFirends;
  } else if (n.contains('relativ')) {
    icon = icons.icRelatives;
  } else {
    icon = [
      icons.icFamily,
      icons.icParents,
      icons.icFirends,
      icons.icRelatives,
    ][index % 4];
  }
  return _GroupStyle(color, icon);
}

/// Whole numbers render without a decimal; fractional scores keep one place.
String _formatScore(double v) =>
    v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(1);

class _RelationshipsGrid extends StatelessWidget {
  const _RelationshipsGrid({
    required this.relationships,
    required this.onGroupTap,
  });

  final List<DashboardRelationship> relationships;
  final void Function(int id, String name) onGroupTap;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < relationships.length; i += 2) {
      final left = relationships[i];
      final right = i + 1 < relationships.length ? relationships[i + 1] : null;
      if (rows.isNotEmpty) rows.add(SizedBox(height: 14.h));
      rows.add(
        Row(
          children: [
            Expanded(
              child: _RelationshipCard(
                relationship: left,
                style: _styleFor(context, left.name, i),
                onTap: () => onGroupTap(left.id, left.name),
              ),
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: right == null
                  ? const SizedBox.shrink()
                  : _RelationshipCard(
                      relationship: right,
                      style: _styleFor(context, right.name, i + 1),
                      onTap: () => onGroupTap(right.id, right.name),
                    ),
            ),
          ],
        ),
      );
    }
    return Column(children: rows);
  }
}

class _RelationshipCard extends StatelessWidget {
  const _RelationshipCard({
    required this.relationship,
    required this.style,
    required this.onTap,
  });

  final DashboardRelationship relationship;
  final _GroupStyle style;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        height: 165.h,
        padding: EdgeInsets.all(13.r),
        decoration: BoxDecoration(
          color: style.color,
          borderRadius: BorderRadius.circular(30.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 62.r,
                  height: 62.r,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: colors.bgColors.bgWhite.withValues(alpha: 0.45),
                    shape: BoxShape.circle,
                  ),
                  child: style.icon.svg(),
                ),
                Icon(
                  Icons.more_horiz,
                  size: 22.sp,
                  color: colors.textColors.textStaticBlack,
                ),
              ],
            ),
            SizedBox(height: 5.5.h),
            Text(
              relationship.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textStyles.body.sfMBody14.copyWith(
                color: colors.textColors.textStaticBlack,
              ),
            ),
            SizedBox(height: 4.h),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  _formatScore(relationship.interactionScore),
                  style: textStyles.body.cDMBody30.copyWith(
                    color: colors.textColors.textStaticBlack,
                  ),
                ),
                SizedBox(width: 6.w),
                Padding(
                  padding: EdgeInsets.only(bottom: 6.h),
                  child: Text(
                    context.familyLocale.score,
                    style: textStyles.body.sfRBody12.copyWith(
                      color: colors.textColors.textStaticBlack.withValues(alpha: 0.7),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _GridMessage extends StatelessWidget {
  const _GridMessage({required this.text, this.onRetry});

  final String text;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 28.h, horizontal: 16.w),
      decoration: BoxDecoration(
        color: colors.bgColors.bgWhite,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: colors.containerColors.strokeSoftBorder),
      ),
      child: Column(
        children: [
          Text(
            text,
            textAlign: TextAlign.center,
            style: textStyles.body.rBody14.copyWith(color: colors.textColors.textGrey700),
          ),
          if (onRetry != null) ...[
            SizedBox(height: 10.h),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onRetry,
              child: Text(
                context.familyLocale.retry,
                style: textStyles.body.sbBody14.copyWith(color: colors.textColors.textTertiary600),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _UpcomingEventsSection extends StatelessWidget {
  const _UpcomingEventsSection({required this.onEventTap});

  final ValueChanged<int> onEventTap;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<GetEventsListBloc>(
      create: (_) => GetIt.I<GetEventsListBloc>()..add(_kEventsQuery),
      child: _UpcomingEventsView(onEventTap: onEventTap),
    );
  }
}

const _kEventsQuery = FetchEventsListEvent(
  category: '3',
  ordering: '-start_time',
  pageSize: 50,
  page: 1,
);

class _UpcomingEventsView extends StatelessWidget {
  const _UpcomingEventsView({required this.onEventTap});

  final ValueChanged<int> onEventTap;

  void _refetch(BuildContext context) => context.read<GetEventsListBloc>().add(_kEventsQuery);

  @override
  Widget build(BuildContext context) {
    return Updater(
      onResume: () => _refetch(context),
      child: BlocBuilder<GetEventsListBloc, GetEventsListState>(
        builder: (context, state) {
          if (state.status == Statuses.initial || state.status.isLoading) {
            return SizedBox(
              height: 120.h,
              child: const Center(
                child: ExcludeSemantics(child: CircularProgressIndicator()),
              ),
            );
          }
          if (state.status.isError) {
            return _GridMessage(
              text: context.familyLocale.couldNotLoadEvents,
              onRetry: () => _refetch(context),
            );
          }
          final events = _upcomingEvents(state.eventsList?.results);
          if (events.isEmpty) {
            return _GridMessage(text: context.familyLocale.noUpcomingEventsYet);
          }
          return Column(
            children: [
              for (final e in events)
                Padding(
                  padding: EdgeInsets.only(bottom: 14.h),
                  child: FamilyEventCard(
                    event: e,
                    onTap: (e.id ?? 0) > 0 ? () => onEventTap(e.id!) : null,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

const _hiddenEventStatuses = {'completed', 'deleted', 'cancelled'};

List<EventResponseModel> _upcomingEvents(List<EventResponseModel>? results) {
  if (results == null) return const [];
  final now = DateTime.now();
  final upcoming = results
      .where((e) => e.startTime != null && !e.startTime!.isBefore(now))
      .where((e) => !_hiddenEventStatuses.contains(e.status?.toLowerCase()))
      .toList()
    ..sort((a, b) => a.startTime!.compareTo(b.startTime!));
  return upcoming.take(4).toList();
}
