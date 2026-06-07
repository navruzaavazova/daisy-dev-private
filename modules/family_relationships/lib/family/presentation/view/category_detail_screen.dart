import 'package:actions/actions.dart' show Updater;
import 'package:common_base/common_base.dart';
import 'package:family_relationships/family/di/family_di_module.dart';
import 'package:family_relationships/family/domain/models/group_statistics.dart';
import 'package:family_relationships/family/presentation/bloc/groups/group_members_bloc.dart';
import 'package:family_relationships/family/presentation/bloc/groups/group_statistics_bloc.dart';
import 'package:family_relationships/family/presentation/router/category_detail_router.dart';
import 'package:family_relationships/people/domain/model/person.dart';
import 'package:flutter/material.dart';

class CategoryDetailScreen extends StatelessWidget {
  const CategoryDetailScreen({
    required this.title,
    required this.groupId,
    required this.router,
    this.module = const FamilyDiModule(),
    super.key,
  });

  final String title;
  final int groupId;

  final CategoryDetailRouter router;
  final FamilyDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget<FamilyDiModule>(
      module: module,
      builder: (context, module) => MultiBlocProvider(
        providers: [
          BlocProvider<GroupMembersBloc>(
            create: (_) => module.get<GroupMembersBloc>()
              ..add(FetchGroupMembersEvent(groupId)),
          ),
          BlocProvider<GroupStatisticsBloc>(
            create: (_) => module.get<GroupStatisticsBloc>()
              ..add(FetchGroupStatisticsEvent(groupId)),
          ),
        ],
        child: _CategoryDetailView(
          title: title,
          groupId: groupId,
          router: router,
        ),
      ),
    );
  }
}

class _CategoryDetailView extends StatefulWidget {
  const _CategoryDetailView({
    required this.title,
    required this.groupId,
    required this.router,
  });

  final String title;
  final int groupId;
  final CategoryDetailRouter router;

  @override
  State<_CategoryDetailView> createState() => _CategoryDetailViewState();
}

class _CategoryDetailViewState extends State<_CategoryDetailView> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final pos = _scrollController.position;
    if (pos.pixels >= pos.maxScrollExtent - 240) {
      context.read<GroupMembersBloc>().add(const LoadMoreGroupMembersEvent());
    }
  }

  void _refreshOnReturn() {
    if (!mounted) return;
    context
        .read<GroupMembersBloc>()
        .add(FetchGroupMembersEvent(widget.groupId));
    context
        .read<GroupStatisticsBloc>()
        .add(FetchGroupStatisticsEvent(widget.groupId));
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;

    return Updater(
      onResume: _refreshOnReturn,
      child: Scaffold(
        backgroundColor: colors.bgColors.bgWeak50,
        appBar: MainTopBar(
          title: widget.title,
          onBackPressed: () => widget.router.back(context),
          icon: Icon(
            Icons.more_horiz,
            size: 22.sp,
            color: colors.textColors.textStaticBlack,
          ),
        ),
        body: SafeArea(
          top: false,
          child: SingleChildScrollView(
            controller: _scrollController,
            padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BlocBuilder<GroupStatisticsBloc, GroupStatisticsState>(
                  builder: (context, state) => _StatsRow(
                    stats: state.stats,
                    loading: state.isLoading,
                  ),
                ),
                SizedBox(height: 28.h),
                BlocBuilder<GroupMembersBloc, GroupMembersState>(
                  builder: (context, state) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _MembersHeader(
                          count: state.count,
                          onAddTap: () => widget.router.navigateToAddPerson(
                            context,
                            categoryTitle: widget.title,
                            groupId: widget.groupId,
                          ),
                        ),
                        SizedBox(height: 14.h),
                        ..._membersBody(context, state),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _membersBody(BuildContext context, GroupMembersState state) {
    if (state.isLoading) {
      return [
        Padding(
          padding: EdgeInsets.only(top: 40.h),
          child: const Center(
            child: ExcludeSemantics(child: CircularProgressIndicator()),
          ),
        ),
      ];
    }
    if (state.status.isError) {
      return [
        _MembersMessage(
          text: 'Could not load members.',
          onRetry: () => context
              .read<GroupMembersBloc>()
              .add(FetchGroupMembersEvent(state.groupId)),
        ),
      ];
    }
    if (state.isEmpty) {
      return [const _MembersMessage(text: 'No members in this group yet.')];
    }

    return [
      ...state.members.map(
        (m) => Padding(
          padding: EdgeInsets.only(bottom: 14.h),
          child: _MemberCard(
            member: m,
            onTap: () => widget.router.navigateToPersonDetail(
              context,
              personId: m.id,
              title: widget.title,
            ),
          ),
        ),
      ),
      if (state.isLoadingMore)
        Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          child: const Center(
            child: ExcludeSemantics(child: CircularProgressIndicator()),
          ),
        ),
    ];
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.stats, required this.loading});

  final GroupStatistics? stats;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final s = stats;
    const dash = '—';
    final interaction = s == null ? dash : '${s.interactionScore.round()}%';
    final lastContact =
        s == null ? dash : (_monthDay(s.lastContactedAt) ?? dash);
    final weekly = s == null
        ? dash
        : '${s.actualWeeklyInteractions}/${s.weeklyTargetInteractions}';
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Expanded(child: _StatCard(value: interaction, label: 'Interaction')),
          Expanded(child: _StatCard(value: lastContact, label: 'Last Contact')),
          Expanded(child: _StatCard(value: weekly, label: 'Weekly')),
        ],
      ),
    );
  }
}

const _months = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', //
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];


String? _monthDay(DateTime? date) {
  if (date == null) return null;
  return '${_months[date.month - 1]} ${date.day}';
}


String? _metricsLine(Person member) {
  final m = member.metrics;
  if (m == null || m.isEmpty) return null;

  final parts = <String>[];
  final count = m['interaction_count'];
  if (count != null && count.isNotEmpty) {
    parts.add('$count ${count == '1' ? 'interaction' : 'interactions'}');
  }
  final weekly = m['weekly_activity'];
  if (weekly != null && weekly.isNotEmpty && weekly != '0') {
    parts.add('$weekly this week');
  }
  final last = _monthDay(DateTime.tryParse(m['last_contacted_at'] ?? ''));
  parts.add(last == null ? 'not contacted yet' : 'last $last');

  return parts.isEmpty ? null : parts.join(' · ');
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    return Container(
      padding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 8.w),
      decoration: BoxDecoration(
        color: colors.bgColors.bgWhite,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: colors.containerColors.strokeSoftBorder),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              maxLines: 1,
              style: textStyles.heading.cDSBHead30.copyWith(
                fontSize: 22.sp,
                color: colors.textColors.textStaticBlack,
              ),
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            label,
            textAlign: TextAlign.center,
            style: textStyles.body.rBody14
                .copyWith(color: colors.textColors.textGrey700),
          ),
        ],
      ),
    );
  }
}

class _MembersHeader extends StatelessWidget {
  const _MembersHeader({required this.count, required this.onAddTap});

  final int count;
  final VoidCallback onAddTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Members (${count.toString().padLeft(2, '0')})',
          style: textStyles.heading.cDSBHead30
              .copyWith(color: colors.textColors.textStaticBlack),
        ),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onAddTap,
          child: Text(
            'Add',
            style: textStyles.body.mBody20
                .copyWith(color: colors.textColors.textGrey700),
          ),
        ),
      ],
    );
  }
}

class _MemberCard extends StatelessWidget {
  const _MemberCard({required this.member, required this.onTap});

  final Person member;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    final metricsLine = _metricsLine(member);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: colors.bgColors.bgWhite,
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(color: colors.containerColors.strokeSoftBorder),
        ),
        child: Row(
        children: [
          _Avatar(member: member),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  member.displayName.isEmpty ? 'Unnamed' : member.displayName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textStyles.body.mBody24.copyWith(
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w700,
                    color: colors.textColors.textStaticBlack,
                  ),
                ),
                if (member.subtitle != null) ...[
                  SizedBox(height: 4.h),
                  Text(
                    member.subtitle!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textStyles.body.rBody14
                        .copyWith(color: colors.textColors.textGrey700),
                  ),
                ],
                if (metricsLine != null) ...[
                  SizedBox(height: 4.h),
                  Text(
                    metricsLine,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textStyles.body.rBody12.copyWith(
                      color: colors.textColors.textTertiary600,
                    ),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(width: 8.w),
          Icon(
            Icons.chevron_right,
            size: 22.sp,
            color: colors.textColors.textGrey700,
          ),
          ],
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.member});

  final Person member;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final size = 52.r;
    final fallback = Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      color: colors.containerColors.sage,
      child: Text(
        member.initials,
        style: context.themes.textStyles.body.mBody24.copyWith(
          fontSize: 16.sp,
          fontWeight: FontWeight.w600,
          color: colors.textColors.textStaticBlack,
        ),
      ),
    );

    return ClipOval(
      child: SizedBox(
        width: size,
        height: size,
        child: member.hasAvatar
            ? Image.network(
                member.avatarUrl!,
                width: size,
                height: size,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => fallback,
                loadingBuilder: (context, child, progress) =>
                    progress == null ? child : fallback,
              )
            : fallback,
      ),
    );
  }
}

class _MembersMessage extends StatelessWidget {
  const _MembersMessage({required this.text, this.onRetry});

  final String text;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 32.h, horizontal: 16.w),
      decoration: BoxDecoration(
        color: colors.bgColors.bgWhite,
        borderRadius: BorderRadius.circular(18.r),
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
