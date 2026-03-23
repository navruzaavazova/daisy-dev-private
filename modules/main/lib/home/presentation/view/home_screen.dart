import 'package:actions/actions.dart';
import 'package:auth/auth.dart';
import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';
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
  @override
  void initState() {
    super.initState();
    if (widget.skipVerify == false) {
      context.read<VerifyTokenBloc>().add(const SetVerifyToken());
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final icon = Assets.icons;
    final image = Assets.images;
    final locale = context.mainLocale;
    ;
    final textStyle = context.themes.textStyles;
    final now = DateTime.now();

    final boldStyle = textStyle.body.cDSBBody24;
    final lightStyle = textStyle.body.cDRBody24;

    return BlocListener<VerifyTokenBloc, VerifyTokenState>(
      listenWhen: (prev, curr) =>
          prev.error != curr.error || prev.status != curr.status,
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
      },
      child: Scaffold(
        backgroundColor: color.bgColors.bgWhite,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: SafeArea(
            bottom: false,
            child: SingleChildScrollView(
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
                        onPressed: () {},
                        icon: icon.dashMenu.svg(width: 24, height: 24),
                      ),
                    ],
                  ),
                  Row(
                    spacing: 10.w,
                    children: [
                      Text(
                        DashboardFormatter.formatDayOfWeek(now),
                        style: textStyle.heading.cDMHead64.copyWith(
                          color: color.textColors.textBrand900,
                        ),
                      ),
                      icon.happyMainIcon.svg(
                        width: 45.w,
                        height: 45.h,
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
                            imageUrl: '',
                            onTap: () =>
                                widget.router.navigateToAccount(context),
                          ),
                        ),
                        TextSpan(text: ' '),
                        TextSpan(text: 'Alexa', style: boldStyle),
                        TextSpan(text: ' You have '),
                        WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: icon.dashTime.svg(width: 24.w, height: 24.h),
                        ),
                        TextSpan(text: ' '),
                        TextSpan(text: '3 meetings', style: boldStyle),
                        TextSpan(text: ', '),
                        WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: icon.dashTodo.svg(width: 24.w, height: 24.h),
                        ),
                        TextSpan(text: ' '),
                        TextSpan(text: '3 tasks', style: boldStyle),
                        TextSpan(text: ' and '),
                        WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: icon.dashHeart.svg(width: 24.w, height: 24.h),
                        ),
                        TextSpan(text: ' '),
                        TextSpan(text: '10k steps', style: boldStyle),
                        TextSpan(
                            text: ' to complete. You\'re mostly free after '),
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
                        TextSpan(text: 'Someone', style: boldStyle),
                      ],
                    ),
                  ),
                  SizedBox(height: 30.h),
                  DashboardIndicatorButton(
                    onPressed: () => widget.router.navigateToWork(context),
                    percent: 50,
                    color: color.button.tertiary300,
                    height: 98.h,
                    borderRadius: 20.r,
                    title: locale.work,
                    subtitle: "2 Pending Tasks",
                    icon: icon.dashBriefcase.svg(
                      width: 36.w,
                      height: 36.h,
                    ),
                    child: PercentRow(
                      icon: icon.dashPolygon,
                      percent: '85',
                    ),
                  ),
                  SizedBox(height: 12.h),
                  DashboardIndicatorButton(
                    onPressed: () {},
                    percent: 60,
                    color: color.button.tertiary300,
                    height: 98.h,
                    borderRadius: 20.r,
                    title: locale.family,
                    subtitle: "2 Pending Tasks",
                    icon: icon.dashBriefcase.svg(
                      width: 36.w,
                      height: 36.h,
                    ),
                    child: PercentRow(
                      icon: icon.dashPolygon,
                      percent: '85',
                    ),
                  ),
                  SizedBox(height: 12.h),
                  DashboardIndicatorButton(
                    onPressed: () {},
                    percent: 0,
                    color: color.button.secondary500,
                    height: 98.h,
                    borderRadius: 20.r,
                    title: locale.money,
                    subtitle: "2 Pending Tasks",
                    icon: icon.dashBriefcase.svg(
                      width: 36.w,
                      height: 36.h,
                    ),
                    child: StartButton(
                      onPressed: () {},
                      text: 'Start',
                    ),
                  ),
                  SizedBox(height: 12.h),
                  DashboardIndicatorButton(
                    onPressed: () {},
                    percent: 50,
                    color: color.button.secondary500,
                    height: 98.h,
                    borderRadius: 20.r,
                    title: locale.health,
                    subtitle: "2 Pending Tasks",
                    icon: icon.dashPulse.svg(
                      width: 36.w,
                      height: 36.h,
                    ),
                    child: StartButton(
                      onPressed: () {},
                      text: 'Start',
                    ),
                  ),
                  SizedBox(height: 40.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
