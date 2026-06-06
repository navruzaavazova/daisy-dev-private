import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';

class FamilyScreen extends StatelessWidget {
  const FamilyScreen({super.key, required this.router});

  final FamilyRouter router;

  // TODO(api): replace with real activity stats (completed vs total per day).
  static const _activity = <_DayActivity>[
    _DayActivity(weekday: 'Mon', date: 21, total: 0.32, completed: 0.18),
    _DayActivity(weekday: 'Tue', date: 22, total: 0.52, completed: 0.34),
    _DayActivity(weekday: 'Wed', date: 23, total: 0.80, completed: 0.66),
    _DayActivity(weekday: 'Thu', date: 24, total: 0.56, completed: 0.22),
    _DayActivity(weekday: 'Fri', date: 25, total: 0.30, completed: 0.17),
    _DayActivity(weekday: 'Sat', date: 26, total: 0.64, completed: 0.42),
    _DayActivity(weekday: 'Sun', date: 27, total: 0.84, completed: 0.54),
  ];

  // TODO(api): replace with real upcoming events from the events bloc.
  static const _events = <_FamilyEvent>[
    _FamilyEvent(
      date: '23rd Mar',
      title: 'Mom Birthday Events',
      avatars: 2,
      showCalendar: true,
    ),
    _FamilyEvent(
      date: '25th Mar',
      title: 'John and Maria Anniversary Party',
      avatars: 4,
      showCalendar: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;

    return Scaffold(
      backgroundColor: colors.bgColors.bgWeak50,
      appBar: MainTopBar(
        title: 'Family',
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
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 28.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SectionTitle('Activity Level'),
              SizedBox(height: 16.h),
              const _ActivityCard(activity: _activity),
              SizedBox(height: 16.h),
              _MeetupCard(onPlanTap: () => router.navigateToPlanMeetUp(context)),
              SizedBox(height: 26.h),
              _SectionHeader(
                title: 'Relationships',
                action: 'Recent Interaction',
                onActionTap: () => router.navigateToInteractions(context),
              ),
              SizedBox(height: 16.h),
              _RelationshipsSection(
                onGroupTap: (group) => router.navigateToCategoryDetail(
                  context: context,
                  groupId: group.id,
                  title: group.name,
                ),
              ),
              SizedBox(height: 26.h),
              _SectionHeader(
                title: 'Upcoming Events',
                action: 'Add',
                onActionTap: () => router.navigateToAddEvent(
                  context: context,
                  categoryId: 3,
                ),
              ),
              SizedBox(height: 16.h),
              ..._events.map(
                (e) => Padding(
                  padding: EdgeInsets.only(bottom: 14.h),
                  child: _EventCard(event: e),
                ),
              ),
            ],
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
      style: context.themes.textStyles.heading.sfBHead48.copyWith(
        fontSize: 30.sp,
        color: colors.textColors.textStaticBlack,
      ),
    );
  }
}

/// Section title with a trailing tappable action label on the right.
class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.action,
    required this.onActionTap,
  });

  final String title;
  final String action;
  final VoidCallback onActionTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(child: _SectionTitle(title)),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onActionTap,
          child: Padding(
            padding: EdgeInsets.only(bottom: 4.h),
            child: Text(
              action,
              style: textStyles.body.rBody16.copyWith(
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

class _DayActivity {
  const _DayActivity({
    required this.weekday,
    required this.date,
    required this.total,
    required this.completed,
  });

  final String weekday;
  final int date;

  /// Bar fill ratios in the 0..1 range relative to the chart height.
  final double total;
  final double completed;
}

class _ActivityCard extends StatelessWidget {
  const _ActivityCard({required this.activity});

  final List<_DayActivity> activity;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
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
                      'Activity',
                      style: textStyles.body.sbBody16.copyWith(
                        color: colors.textColors.textStaticBlack,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      'Weekly',
                      style: textStyles.body.rBody12.copyWith(
                        color: colors.textColors.textGrey700,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                'Jan 21 - 27',
                style: textStyles.body.rBody14.copyWith(
                  color: colors.textColors.textGrey700,
                ),
              ),
              SizedBox(width: 4.w),
              Icon(
                Icons.unfold_more,
                size: 18.sp,
                color: colors.textColors.textGrey700,
              ),
            ],
          ),
          SizedBox(height: 22.h),
          SizedBox(
            height: 150.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: activity
                  .map((day) => _ActivityBar(day: day))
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
                          day.weekday,
                          textAlign: TextAlign.center,
                          style: textStyles.body.rBody12.copyWith(
                            color: colors.textColors.textGrey700,
                          ),
                        ),
                        Text(
                          '${day.date}',
                          textAlign: TextAlign.center,
                          style: textStyles.body.rBody12.copyWith(
                            color: colors.textColors.textGrey700,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

/// A single two-tone bar: a light "total" column with a saturated "completed"
/// segment anchored to the bottom.
class _ActivityBar extends StatelessWidget {
  const _ActivityBar({required this.day});

  final _DayActivity day;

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
            heightFactor: day.total.clamp(0.0, 1.0),
            child: Container(
              decoration: BoxDecoration(
                color: base.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
          ),
          FractionallySizedBox(
            heightFactor: day.completed.clamp(0.0, 1.0),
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
    return _Card(
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 16.h),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Meetup',
                  style: textStyles.body.sbBody16.copyWith(
                    color: colors.textColors.textStaticBlack,
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  "You haven't connected with\nFamily in 2 weeks.",
                  style: textStyles.body.rBody12.copyWith(
                    color: colors.textColors.textGrey700,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 12.w),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onPlanTap,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Plan Meet-up',
                  style: textStyles.body.mBody14.copyWith(
                    color: colors.textColors.textStaticBlack,
                  ),
                ),
                SizedBox(width: 4.w),
                Icon(
                  Icons.chevron_right,
                  size: 20.sp,
                  color: colors.textColors.textStaticBlack,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Relationships grid, wired to `GET /relationships/groups/`.
///
/// Self-contained: scopes [FamilyDiModule] and drives a [GroupsBloc]. The API's
/// `icon`/`color` are intentionally not used — each card's icon and colour come
/// from the design system (see [_styleFor]); only `name` and `member_count` are
/// surfaced.
class _RelationshipsSection extends StatelessWidget {
  const _RelationshipsSection({required this.onGroupTap});

  final ValueChanged<RelationshipGroup> onGroupTap;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget<FamilyDiModule>(
      module: const FamilyDiModule(),
      builder: (context, module) => BlocDisposer<GroupsBloc>(
        create: (_) => module.get<GroupsBloc>()..add(const FetchGroupsEvent()),
        builder: (_, bloc) => BlocBuilder<GroupsBloc, GroupsState>(
          bloc: bloc,
          builder: (context, state) {
            if (state.isLoading) {
              return SizedBox(
                height: 344.h,
                child: const Center(
                  // Kept out of the semantics tree: an indeterminate spinner
                  // re-dirties semantics every frame, which trips the new
                  // semantics engine's parent-data check during transitions.
                  child: ExcludeSemantics(child: CircularProgressIndicator()),
                ),
              );
            }
            if (state.status.isError) {
              return _GridMessage(
                text: 'Could not load relationships.',
                onRetry: () => bloc.add(const FetchGroupsEvent()),
              );
            }
            if (state.isEmpty) {
              return const _GridMessage(text: 'No relationship groups yet.');
            }
            return _RelationshipsGrid(
              groups: state.groups,
              onGroupTap: onGroupTap,
            );
          },
        ),
      ),
    );
  }
}

/// Design-system icon + card colour for a group. Maps by name where we
/// recognise it, otherwise cycles the palette so cards stay visually distinct.
class _GroupStyle {
  const _GroupStyle(this.color, this.icon);

  final Color color;
  final IconData icon;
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

  final n = name.toLowerCase();
  IconData icon;
  if (n.contains('family')) {
    icon = Icons.diversity_1;
  } else if (n.contains('parent')) {
    icon = Icons.diversity_3;
  } else if (n.contains('friend')) {
    icon = Icons.groups;
  } else if (n.contains('relativ')) {
    icon = Icons.handshake;
  } else {
    icon = const [
      Icons.diversity_1,
      Icons.diversity_3,
      Icons.groups,
      Icons.handshake,
    ][index % 4];
  }
  return _GroupStyle(color, icon);
}

class _RelationshipsGrid extends StatelessWidget {
  const _RelationshipsGrid({required this.groups, required this.onGroupTap});

  final List<RelationshipGroup> groups;
  final ValueChanged<RelationshipGroup> onGroupTap;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var i = 0; i < groups.length; i += 2) {
      final left = groups[i];
      final right = i + 1 < groups.length ? groups[i + 1] : null;
      if (rows.isNotEmpty) rows.add(SizedBox(height: 14.h));
      rows.add(
        Row(
          children: [
            Expanded(
              child: _RelationshipCard(
                group: left,
                style: _styleFor(context, left.name, i),
                onTap: () => onGroupTap(left),
              ),
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: right == null
                  ? const SizedBox.shrink()
                  : _RelationshipCard(
                      group: right,
                      style: _styleFor(context, right.name, i + 1),
                      onTap: () => onGroupTap(right),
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
    required this.group,
    required this.style,
    required this.onTap,
  });

  final RelationshipGroup group;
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
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: style.color,
          borderRadius: BorderRadius.circular(22.r),
        ),
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 44.r,
                height: 44.r,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: colors.bgColors.bgWhite.withValues(alpha: 0.45),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  style.icon,
                  size: 22.sp,
                  color: colors.textColors.textStaticBlack,
                ),
              ),
              Icon(
                Icons.more_horiz,
                size: 22.sp,
                color: colors.textColors.textStaticBlack,
              ),
            ],
          ),
          const Spacer(),
          Text(
            group.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textStyles.body.mBody14.copyWith(
              color: colors.textColors.textStaticBlack,
            ),
          ),
          SizedBox(height: 2.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                '${group.memberCount}',
                style: textStyles.heading.sfBHead48.copyWith(
                  fontSize: 34.sp,
                  color: colors.textColors.textStaticBlack,
                ),
              ),
              SizedBox(width: 6.w),
              Padding(
                padding: EdgeInsets.only(bottom: 6.h),
                child: Text(
                  group.memberCount == 1 ? 'Member' : 'Members',
                  style: textStyles.body.rBody12.copyWith(
                    color: colors.textColors.textStaticBlack
                        .withValues(alpha: 0.7),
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
            style: textStyles.body.rBody14
                .copyWith(color: colors.textColors.textGrey700),
          ),
          if (onRetry != null) ...[
            SizedBox(height: 10.h),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onRetry,
              child: Text(
                'Retry',
                style: textStyles.body.sbBody14
                    .copyWith(color: colors.textColors.textTertiary600),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _FamilyEvent {
  const _FamilyEvent({
    required this.date,
    required this.title,
    required this.avatars,
    required this.showCalendar,
  });

  final String date;
  final String title;
  final int avatars;
  final bool showCalendar;
}

class _EventCard extends StatelessWidget {
  const _EventCard({required this.event});

  final _FamilyEvent event;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    return _Card(
      padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  event.date,
                  style: textStyles.body.rBody14.copyWith(
                    color: colors.textColors.textGrey700,
                  ),
                ),
              ),
              if (event.showCalendar) ...[
                _EventActionIcon(icon: Icons.calendar_today_outlined),
                SizedBox(width: 14.w),
              ],
              _EventActionIcon(icon: Icons.call_outlined),
              SizedBox(width: 14.w),
              _EventActionIcon(icon: Icons.card_giftcard),
            ],
          ),
          SizedBox(height: 16.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Text(
                  event.title,
                  style: textStyles.body.sbBody20.copyWith(
                    color: colors.textColors.textStaticBlack,
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              _AvatarStack(count: event.avatars),
            ],
          ),
        ],
      ),
    );
  }
}

class _EventActionIcon extends StatelessWidget {
  const _EventActionIcon({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Icon(
      icon,
      size: 20.sp,
      color: context.themes.colors.textColors.textStaticBlack,
    );
  }
}

/// Overlapping avatar circles followed by a dashed "add" circle.
class _AvatarStack extends StatelessWidget {
  const _AvatarStack({required this.count});

  final int count;

  static const _palette = [
    Color(0xffBEC8F9),
    Color(0xffC9E0DD),
    Color(0xffBFDBFE),
    Color(0xffD9E2B1),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final double size = 30.r;
    const double overlap = 10;

    final avatars = List.generate(count, (i) {
      return Padding(
        padding: EdgeInsets.only(left: i == 0 ? 0 : (size - overlap)),
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: _palette[i % _palette.length],
            shape: BoxShape.circle,
            border: Border.all(color: colors.bgColors.bgWhite, width: 2),
          ),
          child: Icon(
            Icons.person,
            size: 16.sp,
            color: colors.bgColors.bgWhite,
          ),
        ),
      );
    });

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...avatars,
        SizedBox(width: 6.w),
        DashedCircle(
          size: size,
          color: colors.containerColors.strokeSoftBorder,
          strokeWidth: 1,
          child: Icon(
            Icons.add,
            size: 16.sp,
            color: colors.textColors.textGrey700,
          ),
        ),
      ],
    );
  }
}
