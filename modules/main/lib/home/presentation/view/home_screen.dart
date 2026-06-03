import 'dart:ui';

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
                                    onTap: () => widget.router
                                        .navigateToAccount(context),
                                  ),
                                ),
                                TextSpan(text: ' '),
                                TextSpan(
                                  text: 'Alexa',
                                ),
                                // TextSpan(
                                //   text:
                                //       ' \nYou’re all set to begin.  Add tasks, schedule meetings, and track your activity to see your daily overview here.',
                                // ),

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
                          ),
                          SizedBox(height: 30.h),
                          DashboardIndicatorButton(
                            onPressed: () {},
                            //TODO: Поставить ограничение на процент, если 0<percent<10, то показывать 10%
                            percent: 0,
                            color:
                                color.button.orangeDash.withValues(alpha: 0.5),
                            height: 98.h,
                            borderRadius: 20.r,
                            title: locale.work,
                            subtitle: "2 Pending Tasks",
                            icon: image.work.image(
                              width: 36.w,
                              height: 36.h,
                            ),
                            child: StartButton(
                              onPressed: () =>
                                  widget.router.navigateToWork(context),
                              text: locale.start,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          DashboardIndicatorButton(
                            onPressed: () {},
                            percent: 0,
                            color: color.button.redDash.withValues(alpha: 0.5),
                            height: 98.h,
                            borderRadius: 20.r,
                            title: locale.health,
                            subtitle: "2 Pending Tasks",
                            icon: image.heart.image(
                              width: 36.w,
                              height: 36.h,
                            ),
                            child: StartButton(
                              onPressed: () {},
                              text: locale.start,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          DashboardIndicatorButton(
                            onPressed: () {},
                            percent: 0,
                            color:
                                color.button.greenDash.withValues(alpha: 0.5),
                            height: 98.h,
                            borderRadius: 20.r,
                            title: locale.family,
                            subtitle: "2 Pending Tasks",
                            icon: image.family.image(
                              width: 36.w,
                              height: 36.h,
                            ),
                            child: StartButton(
                              onPressed: () {
                                widget.router.navigateToFamily(context);
                              },
                              text: locale.start,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          DashboardIndicatorButton(
                            onPressed: () {},
                            percent: 0,
                            color:
                                color.button.tertiary300.withValues(alpha: 0.5),
                            height: 98.h,
                            borderRadius: 20.r,
                            title: 'Finance',
                            subtitle: "2 Pending Tasks",
                            icon: image.finance.image(
                              width: 36.w,
                              height: 36.h,
                            ),
                            child: StartButton(
                              onPressed: () {},
                              text: locale.start,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          DashboardIndicatorButton(
                            onPressed: () {},
                            percent: 0,
                            color: color.button.blueDash.withValues(alpha: 0.5),
                            height: 98.h,
                            borderRadius: 20.r,
                            title: 'Relax',
                            subtitle: "2 Pending Tasks",
                            icon: image.relax.image(
                              width: 36.w,
                              height: 36.h,
                            ),
                            child: StartButton(
                              onPressed: () {},
                              text: locale.start,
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
    );
  }
}
