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
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
    final color = context.themes.colors;
    final asset = Assets.icons;
    final textStyle = context.themes.textStyles;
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
              await pushService.requestNotificationPermission();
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
            router: widget.router,
          ),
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
                  FlowerStats(
                    router: widget.router,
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
