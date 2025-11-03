import 'package:actions/actions.dart';
import 'package:ai_assistant/ai_assistant.dart';
import 'package:auth/auth.dart';
import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:main/main.dart';
import 'package:network/network.dart';
import 'package:notification/notification.dart';
import 'package:get_it/get_it.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.router});
  final HomeRouter router;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  void initState() {
    super.initState();
    context.read<VerifyTokenBloc>().add(const SetVerifyToken());
  }

  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
    final color = context.themes.colors;
    final asset = Assets.icons;
    final textStyle = context.themes.textStyles;
    return BlocListener<VerifyTokenBloc, VerifyTokenState>(
      listener: (context, state) {
        if (state.status.isError || state.error is InvalidRefreshTokenFailure) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              widget.router.navigateToSignIn(context);
            }
          });
        }
        if (state.status.isSuccess && state.error == null) {
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            final pushService = GetIt.instance<PushNotificationService>();
            await pushService.requestNotificationPermission();
            final syncService = AppleSyncService(
              eventsBloc: context.read<GetEventsListBloc>(),
              appleBloc: context.read<GetAppleEventsBloc>(),
              createBloc: context.read<CreateEventBloc>(),
            );
            syncService.syncAppleEvents();
          });
        }
      },
      child: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
              colors: context.themes.colors.bgColors.bgGradient,
              center: Alignment(0, -0.3),
              stops: [0, 1],
              radius: 1.5),
        ),
        child: Scaffold(
          key: scaffoldKey,
          drawer: MenuPanel(
            toHistoryAndReports: () => widget.router.navigateToHistoryAndReports(context,
          ),),
          appBar: CustomAppBar(
            title: 'Hello, User!',
            avatar: CustomAvatar(
              borderColor: color.button.greenBorder.withValues(alpha: 0.7),
              size: 24.h,
              borderWidth: 1.5,
              onTap: () => widget.router.navigateToAccount(context),
              imageUrl: '',
            ),
            leftIconPress: () {
              scaffoldKey.currentState?.openDrawer();
            },
            leftIcon: asset.menuIcon.svg(
              width: 24,
              height: 24,
            ),
            textStyle: textStyle.heading.sbHead20,
            appBarBg: color.bgColors.transparent,
          ),
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  DaisyFlower(
                    navigateToWork: () => widget.router.navigateToWork(context),
                    navigateToFamily: () =>
                        widget.router.navigateToFamily(context),
                    navigateToHealth: () =>
                        widget.router.navigateToHealth(context),
                    navigateToLeisure: () =>
                        widget.router.navigateToLeisure(context),
                    navigateToMoney: () =>
                        widget.router.navigateToFinance(context),
                  ),
                  CustomButton(
                    onPressed: () => showModalBottomSheet(
                      context: context,
                      builder: (context) => const VoiceAssistantSheet(),
                    ),
                    borderRadius: 50.r,
                    borderColor:
                        color.button.greenBorder.withValues(alpha: 0.7),
                    buttonColor: color.button.bgSecondary,
                    height: 65.h,
                    width: 65.w,
                    child: asset.voiceIcon.svg(
                      width: 20.w,
                      height: 32.h,
                    ),
                  ),
                  SizedBox(
                    height: 11.h,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CommonContainer(
                          width: 173.h,
                          borderRadius: 15.r,
                          borderColor:
                              color.containerColors.greenBorderColor.withValues(
                            alpha: 0.7,
                          ),
                          bgColor: color.containerColors.bgColor,
                          child: ProgressWidget(
                            workIndex: "2",
                            familyIndex: "2",
                            restIndex: "4",
                            healthIndex: "5",
                            moneyIndex: "8",
                          ),
                        ),
                        CommonContainer(
                          width: 173.h,
                          borderRadius: 15.r,
                          borderColor:
                              color.containerColors.greenBorderColor.withValues(
                            alpha: 0.7,
                          ),
                          bgColor: color.containerColors.bgColor,
                          child: DynamicsWidget(),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(bottom: 4.h),
                    child: CommonContainer(
                      width: double.infinity,
                      borderRadius: 15,
                      borderColor:
                          color.containerColors.greenBorderColor.withValues(
                        alpha: 0.7,
                      ),
                      bgColor: color.containerColors.bgColor,
                      child: EfficiencyLevelWidget(
                        value: '67',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
