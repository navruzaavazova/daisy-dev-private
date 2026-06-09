import 'dart:ui';

import 'package:account/account.dart';
import 'package:actions/actions.dart';
import 'package:auth/auth.dart';
import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';
import 'package:family_relationships/family/data/data_source/dashboard_remote_data_source.dart';
import 'package:family_relationships/family/data/repository/dashboard_repository_impl.dart';
import 'package:family_relationships/family/domain/use_case/get_dashboard_use_case.dart';
import 'package:flutter/material.dart';
import 'package:main/main.dart';
import 'package:network/network.dart';
import 'package:notification/notification.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.router, required this.skipVerify});
  final HomeRouter router;
  final bool skipVerify;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _workDone = 0;
  int _workPending = 0;
  int _workTotal = 0;

  double get _workDonePercent => _workTotal > 0 ? (_workDone / _workTotal) * 100 : 0;

  // Family card data from the relationships dashboard (/relationships/dashboard/):
  // weekly interaction target vs actual. Progress = actual/target, pending = the
  // remaining interactions to hit the week's target.
  int _familyPending = 0;
  double _familyPercent = 0;
  double _familyTarget = 0;

  @override
  void initState() {
    super.initState();
    if (widget.skipVerify == false) {
      context.read<VerifyTokenBloc>().add(const SetVerifyToken());
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _loadProfile();
      _loadCategoryStats();
      _loadWorkTaskStats();
      _loadFamilyDashboard();
    });
  }

  ({DateTime start, DateTime end}) get _thisWeek {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final monday = today.subtract(Duration(days: now.weekday - 1));
    final sunday = DateTime(monday.year, monday.month, monday.day + 6, 23, 59, 59);
    return (start: monday, end: sunday);
  }

  void _loadCategoryStats() {
    final week = _thisWeek;
    context
        .read<CategoryStatsBloc>()
        .add(SetCategoryStatsEvent(startTime: week.start, endTime: week.end));
  }

  /// Profile name + photo for the header avatars. Cache-first: the bloc emits
  /// the locally persisted profile instantly, then refreshes from the network.
  void _loadProfile() {
    context.read<GetProfileInfoBloc>().add(SetGetProfileInfoEvent());
  }

  /// Refresh everything the dashboard shows. Wired to [Updater.onResume].
  void _refreshOnReturn() {
    _loadProfile();
    _loadCategoryStats();
    _loadWorkTaskStats();
    _loadFamilyDashboard();
  }

  // Family card: weekly relationship activity from /relationships/dashboard/.
  // Built directly off the global ApiService (the dashboard DI is scoped to the
  // family screens, so it isn't in GetIt here) to reuse the existing parsing.
  Future<void> _loadFamilyDashboard() async {
    final week = _thisWeek;
    final useCase = GetDashboardUseCase(
      repository: DashboardRepositoryImpl(
        remoteDataSource: DashboardRemoteDataSource(
          apiService: GetIt.I<ApiService>(),
        ),
      ),
    );
    final result = await useCase(
      DashboardParams(startTime: week.start, endTime: week.end),
    );
    if (!mounted) return;
    result.fold(
      onFailure: (_) {},
      onSuccess: (data) {
        var target = 0.0;
        var actual = 0.0;
        for (final d in data.activity) {
          target += d.target;
          actual += d.actual;
        }
        final remaining = target - actual;
        setState(() {
          _familyTarget = target;
          _familyPercent =
              target > 0 ? ((actual / target) * 100).clamp(0, 100).toDouble() : 0;
          _familyPending = remaining > 0 ? remaining.round() : 0;
        });
      },
    );
  }


  Future<void> _loadWorkTaskStats() async {
    final week = _thisWeek;
    final result = await GetIt.I<TaskStatsUseCase>()(
      StatsQueryUseCaseParams(startTime: week.start, endTime: week.end),
    );
    if (!mounted) return;
    result.fold(
      onFailure: (_) {},
      onSuccess: (stats) {
        var done = 0;
        var pending = 0;
        var total = 0;
        for (final s in stats ?? const <TaskStatsModel>[]) {
          done += s.completed;
          pending += s.notCompleted;
          total += s.total;
        }
        setState(() {
          _workDone = done;
          _workPending = pending;
          _workTotal = total;
        });
      },
    );
  }

  CategoryStatsResponseModel? _statFor(
    List<CategoryStatsResponseModel> stats,
    List<String> keywords,
  ) {
    for (final s in stats) {
      final name = s.categoryName.toLowerCase();
      if (keywords.any(name.contains)) return s;
    }
    return null;
  }

  String _pendingText(int n) => '$n Pending ${n == 1 ? 'Task' : 'Tasks'}';

  String _pendingLabel(CategoryStatsResponseModel? stat) => _pendingText(stat?.notCompleted ?? 0);

  double _percentFor(CategoryStatsResponseModel? stat) {
    final total = stat?.total ?? 0;
    if (total <= 0) return 0;
    return (stat!.completed / total) * 100;
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final icon = Assets.icons;
    final image = Assets.images;
    final locale = context.mainLocale;
    final textStyle = context.themes.textStyles;
    final now = DateTime.now();

    final boldStyle = textStyle.body.cDSBBody24;
    final lightStyle = textStyle.body.cDRBody24;

    // Name + photo for the header avatars, sourced from the cache-first
    // GetProfileInfoBloc (local storage first, then network refresh).
    final profile = context.watch<GetProfileInfoBloc>().state.profile;
    final profilePhoto = profile?.profilePicture ?? '';
    final profileName = profile?.firstName ?? '';

    // Per-category pending counts + completion % (this week). Rebuilds when the
    // stats land; empty until then.
    final categoryStats = context.watch<CategoryStatsBloc>().state.categoryStats ??
        const <CategoryStatsResponseModel>[];

    final categoryStats =
        context.watch<CategoryStatsBloc>().state.categoryStats ??
            const <CategoryStatsResponseModel>[];
    final healthStat = _statFor(categoryStats, ['health', 'sport']);
    final financeStat = _statFor(categoryStats, ['financ', 'money']);
    final relaxStat = _statFor(categoryStats, ['relax', 'leisure']);


    Widget trailing(int total, double percent, VoidCallback onTap) => total > 0
        ? PercentRow(
            icon: icon.dashPolygon,
            percent: '${percent.round()}',
          )
        : StartButton(onPressed: onTap, text: locale.start);

    return Updater(
      onResume: _refreshOnReturn,
      child: BlocListener<VerifyTokenBloc, VerifyTokenState>(
        listenWhen: (prev, curr) => prev.error != curr.error || prev.status != curr.status,
        listener: (context, state) {
          if (widget.skipVerify == false) {
            if (state.error is InvalidRefreshTokenFailure) {
              widget.router.navigateToSignIn(context);
            } else if (state.status.isSuccess) {
              WidgetsBinding.instance.addPostFrameCallback((_) async {
                final pushService = GetIt.instance<PushNotificationService>();
                await pushService.init();
                final syncService = AppleSyncService(
                  eventsBloc: context.read<GetEventsListBloc>(),
                  appleBloc: context.read<GetAppleEventsBloc>(),
                  createBloc: context.read<CreateEventBloc>(),
                );
                syncService.syncAppleEvents();
              });
            }
          }
        }
      },
      child: Scaffold(
        backgroundColor: color.bgColors.bgWeak50,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: SafeArea(
            bottom: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomAvatar(
                      size: 40.h,
                      onTap: () => widget.router.navigateToAccount(context),
                      imageUrl: '',
                    ),
                    IconButton(
                      onPressed: () {
                        showDialog(
                          fullscreenDialog: true,
                          barrierColor: Colors.black.withValues(alpha: 0.7),
                          context: context,
                          builder: (context) => AIQuicker(
                            goBack: () => widget.router.back(context),
                            goVoice: () => widget.router.navigateToAssistant(
                              context,
                            ),
                            goCategory: (category) =>
                                widget.router.navigateToInteractionCategory(
                              context,
                              category,
                            ),
                          ),
                        );
                      },
                      icon: icon.dashMenu.svg(width: 24, height: 24),
                    ),
                  ],
                ),
                Expanded(
                  child: Stack(
                    children: [
                      CustomAvatar(
                        size: 40.h,
                        onTap: () => widget.router.navigateToAccount(context),
                        imageUrl: profilePhoto,
                      ),
                      IconButton(
                        onPressed: () {
                          showDialog(
                            fullscreenDialog: true,
                            barrierColor: Colors.black.withValues(alpha: 0.9),
                            context: context,
                            builder: (context) => AIQuicker(
                              goBack: () => widget.router.back(context),
                              goVoice: () => widget.router.navigateToAssistant(
                                context,
                              ),
                            ),
                          );
                        },
                        icon: icon.dashMenu.svg(width: 24, height: 24),
                      ),
                    ],
                  ),
                  Expanded(
                    child: Stack(
                      children: [
                        ListView(
                          children: [
                            Row(
                              spacing: 10.w,
                              children: [
                                Text(
                                  DashboardFormatter.formatDayOfWeek(now),
                                  style: textStyle.heading.cDMHead64.copyWith(
                                    color: color.textColors.textBrand900,
                                  ),
                                ),
                                TextSpan(text: ' '),
                                TextSpan(
                                  text: 'Alexa',
                                ),
                                TextSpan(text: ' You have'),
                                WidgetSpan(
                                  alignment: PlaceholderAlignment.middle,
                                  child: icon.dashTime
                                      .svg(width: 24.w, height: 24.h),
                                ),
                                TextSpan(text: ' '),
                                WidgetSpan(
                                  child: GestureDetector(
                                    onTap: () {
                                      showGeneralDialog(
                                        context: context,
                                        barrierDismissible: true,
                                        barrierLabel: "Close",
                                        barrierColor: color.bgColors.bgBlack
                                            .withValues(alpha: 0.7),
                                        pageBuilder: (context, _, __) {
                                          return GestureDetector(
                                            onTap: () => Navigator.pop(context),
                                            child: MeetingDialog(),
                                          );
                                        },
                                      );
                                    },
                                    child: Text(
                                      '3 meetings',
                                      style: boldStyle,
                                    ),
                                  ),
                                ),
                                TextSpan(text: ', '),
                                WidgetSpan(
                                  alignment: PlaceholderAlignment.middle,
                                  child: icon.dashTodo
                                      .svg(width: 24.w, height: 24.h),
                                ),
                                TextSpan(text: ' '),

                                WidgetSpan(
                                  child: GestureDetector(
                                    onTap: () {
                                      showGeneralDialog(
                                        context: context,
                                        barrierDismissible: true,
                                        barrierLabel: "Close",
                                        barrierColor: color.bgColors.bgBlack
                                            .withValues(alpha: 0.7),
                                        pageBuilder: (context, _, __) {
                                          return GestureDetector(
                                            onTap: () => Navigator.pop(context),
                                            child: TaskDialog(),
                                          );
                                        },
                                      );
                                    },
                                    child: Text(
                                      '3 tasks',
                                      style: boldStyle,
                                    ),
                                  ),
                                ),
                                TextSpan(text: ' and '),
                                WidgetSpan(
                                  alignment: PlaceholderAlignment.middle,
                                  child: icon.dashHeart
                                      .svg(width: 24.w, height: 24.h),
                                ),
                                TextSpan(text: ' '),
                                TextSpan(text: '10k steps', style: boldStyle),
                                TextSpan(
                                    text:
                                        ' to complete. You\'re mostly free after '),
                                WidgetSpan(
                                  alignment: PlaceholderAlignment.middle,
                                  child: icon.dashClock
                                      .svg(width: 24.w, height: 24.h),
                                ),
                                TextSpan(text: '4 pm', style: boldStyle),
                                TextSpan(text: ' and can call '),
                                WidgetSpan(
                                  alignment: PlaceholderAlignment.middle,
                                  child: icon.dashUsers
                                      .svg(width: 24.w, height: 24.h),
                                ),
                                TextSpan(text: ' '),
                                WidgetSpan(
                                  child: GestureDetector(
                                    onTap: () {
                                      showGeneralDialog(
                                        context: context,
                                        barrierDismissible: true,
                                        barrierLabel: "Close",
                                        barrierColor: color.bgColors.bgBlack
                                            .withValues(alpha: 0.7),
                                        pageBuilder: (context, _, __) {
                                          return GestureDetector(
                                            onTap: () => Navigator.pop(context),
                                            child: ContactDialog(
                                              name: 'Sophia Williams',
                                              imageUrl: '',
                                              toCall: () {},
                                            ),
                                          );
                                        },
                                      );
                                    },
                                    child: Text(
                                      'Someone',
                                      style: boldStyle,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              DashboardFormatter.formatDayWithSuffix(now),
                              style: textStyle.body.sfRBody16.copyWith(
                                color: color.textColors.textBrand900,
                              ),
                            ),
                            SizedBox(height: 12.h),
                            RichText(
                              text: TextSpan(
                                style: lightStyle,
                                children: [
                                  TextSpan(text: 'Good morning, '),
                                  WidgetSpan(
                                    alignment: PlaceholderAlignment.middle,
                                    child: CustomAvatar(
                                      size: 24.h,
                                      imageUrl: profilePhoto,
                                      onTap: () => widget.router.navigateToAccount(context),
                                    ),
                                  ),
                                  TextSpan(text: ' '),
                                  TextSpan(
                                    text: profileName,
                                  ),
                                  // TextSpan(
                                  //   text:
                                  //       ' \nYou’re all set to begin.  Add tasks, schedule meetings, and track your activity to see your daily overview here.',
                                  // ),

                                  TextSpan(text: ' You have'),
                                  WidgetSpan(
                                    alignment: PlaceholderAlignment.middle,
                                    child: icon.dashTime.svg(width: 24.w, height: 24.h),
                                  ),
                                  TextSpan(text: ' '),
                                  WidgetSpan(
                                    child: GestureDetector(
                                      onTap: () {
                                        showGeneralDialog(
                                          context: context,
                                          barrierDismissible: true,
                                          barrierLabel: "Close",
                                          barrierColor:
                                              color.bgColors.bgBlack.withValues(alpha: 0.7),
                                          pageBuilder: (context, _, __) {
                                            return GestureDetector(
                                              onTap: () => Navigator.pop(context),
                                              child: MeetingDialog(),
                                            );
                                          },
                                        );
                                      },
                                      child: Text(
                                        '3 meetings',
                                        style: boldStyle,
                                      ),
                                    ),
                                  ),
                                  TextSpan(text: ', '),
                                  WidgetSpan(
                                    alignment: PlaceholderAlignment.middle,
                                    child: icon.dashTodo.svg(width: 24.w, height: 24.h),
                                  ),
                                  TextSpan(text: ' '),

                                  WidgetSpan(
                                    child: GestureDetector(
                                      onTap: () {
                                        showGeneralDialog(
                                          context: context,
                                          barrierDismissible: true,
                                          barrierLabel: "Close",
                                          barrierColor:
                                              color.bgColors.bgBlack.withValues(alpha: 0.7),
                                          pageBuilder: (context, _, __) {
                                            return GestureDetector(
                                              onTap: () => Navigator.pop(context),
                                              child: TaskDialog(),
                                            );
                                          },
                                        );
                                      },
                                      child: Text(
                                        '3 tasks',
                                        style: boldStyle,
                                      ),
                                    ),
                                  ),
                                  TextSpan(text: ' and '),
                                  WidgetSpan(
                                    alignment: PlaceholderAlignment.middle,
                                    child: icon.dashHeart.svg(width: 24.w, height: 24.h),
                                  ),
                                  TextSpan(text: ' '),
                                  TextSpan(text: '10k steps', style: boldStyle),
                                  TextSpan(text: ' to complete. You\'re mostly free after '),
                                  WidgetSpan(
                                    alignment: PlaceholderAlignment.middle,
                                    child: icon.dashClock.svg(width: 24.w, height: 24.h),
                                  ),
                                  TextSpan(text: '4 pm', style: boldStyle),
                                  TextSpan(text: ' and can call '),
                                  WidgetSpan(
                                    alignment: PlaceholderAlignment.middle,
                                    child: icon.dashUsers.svg(width: 24.w, height: 24.h),
                                  ),
                                  TextSpan(text: ' '),
                                  WidgetSpan(
                                    child: GestureDetector(
                                      onTap: () {
                                        showGeneralDialog(
                                          context: context,
                                          barrierDismissible: true,
                                          barrierLabel: "Close",
                                          barrierColor:
                                              color.bgColors.bgBlack.withValues(alpha: 0.7),
                                          pageBuilder: (context, _, __) {
                                            return GestureDetector(
                                              onTap: () => Navigator.pop(context),
                                              child: ContactDialog(
                                                name: 'Sophia Williams',
                                                imageUrl: '',
                                                toCall: () {},
                                              ),
                                            );
                                          },
                                        );
                                      },
                                      child: Text(
                                        'Someone',
                                        style: boldStyle,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 30.h),
                            DashboardIndicatorButton(
                              onPressed: () => widget.router.navigateToWork(context),
                              //TODO: Поставить ограничение на процент, если 0<percent<10, то показывать 10%
                              percent: _workDonePercent,
                              color: color.button.orangeDash.withValues(alpha: 0.5),
                              height: 98.h,
                              borderRadius: 20.r,
                              title: locale.work,
                              subtitle: _pendingText(_workPending),
                              icon: image.work.image(
                                width: 36.w,
                                height: 36.h,
                              ),
                              child: trailing(
                                _workTotal,
                                _workDonePercent,
                                () => widget.router.navigateToWork(context),
                              ),
                            ),
                            SizedBox(height: 12.h),
                            DashboardIndicatorButton(
                              onPressed: () => widget.router.navigateToHealth(
                                context: context,
                                isNewUser: false,
                              ),
                              percent: _percentFor(healthStat),
                              color: color.button.redDash.withValues(alpha: 0.5),
                              height: 98.h,
                              borderRadius: 20.r,
                              title: locale.health,
                              subtitle: _pendingLabel(healthStat),
                              icon: image.heart.image(
                                width: 36.w,
                                height: 36.h,
                              ),
                              child: trailing(
                                healthStat?.total ?? 0,
                                _percentFor(healthStat),
                                () => widget.router.navigateToHealth(
                                  context: context,
                                  isNewUser: true,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 12.h),
                          DashboardIndicatorButton(
                            onPressed: () =>
                                widget.router.navigateToFamily(context),
                            percent: _familyPercent,
                            color:
                                color.button.greenDash.withValues(alpha: 0.5),
                            height: 98.h,
                            borderRadius: 20.r,
                            title: locale.family,
                            subtitle: _pendingText(_familyPending),
                            icon: image.family.image(
                              width: 36.w,
                              height: 36.h,
                            ),
                            child: trailing(
                              _familyTarget.round(),
                              _familyPercent,
                              () => widget.router.navigateToFamily(context),
                            ),
                            SizedBox(height: 12.h),
                            DashboardIndicatorButton(
                              onPressed: () => widget.router.navigateToLeisure(context),
                              percent: _percentFor(relaxStat),
                              color: color.button.blueDash.withValues(alpha: 0.5),
                              height: 98.h,
                              borderRadius: 20.r,
                              title: 'Relax',
                              subtitle: _pendingLabel(relaxStat),
                              icon: image.relax.image(
                                width: 36.w,
                                height: 36.h,
                              ),
                              child: trailing(
                                relaxStat?.total ?? 0,
                                _percentFor(relaxStat),
                                () => widget.router.navigateToLeisure(context),
                              ),
                            ),
                            SizedBox(height: 40.h),
                          ],
                        ),
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          child: IgnorePointer(
                            child: ClipRect(
                              child: BackdropFilter(
                                filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                                child: Container(
                                  height: 70.h,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Colors.white.withValues(alpha: 0.0),
                                        Colors.white.withValues(alpha: 0.75),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          floatingActionButton: GlowingButton(
            onPressed: () => widget.router.navigateToInteraction(context),
            borderRadius: 32.5.r,
            height: 64.h,
            width: 64.w,
            glassColor: color.button.bgSecondary.withValues(alpha: 0.05),
            child: Padding(
              padding: EdgeInsets.all(22.w),
              child: icon.icMic01.svg(
                width: 18.w,
                height: 18.h,
                color: color.button.brandMain,
              ),
            ),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
        ),
      ),
    );
  }
}
