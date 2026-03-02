import 'package:actions/actions.dart';
import 'package:ai_assistant/ai_assistant.dart';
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

  String _dayAbbr(int weekday) {
    const list = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return list[weekday - 1];
  }

  String _dayName(int weekday) {
    const list = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    return list[weekday - 1];
  }

  String _monthYear(DateTime date) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    final yr = date.year.toString().substring(2);
    return "${months[date.month - 1]}'$yr";
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final icon = Assets.icons;
    final image = Assets.images;
    final textStyle = context.themes.textStyles;
    final now = DateTime.now();

    const greyText = Color(0xFF8E8E93);
    final bodyBase =
        textStyle.body.sfMBody23.copyWith(color: greyText, height: 1.55);
    final boldDark =
        textStyle.body.sfBBody23.copyWith(color: Colors.black, height: 1.55);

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
        appBar: CustomAppBar(
          avatar: CustomAvatar(
            size: 40.h,
            onTap: () => widget.router.navigateToAccount(context),
            imageUrl: '',
          ),
          subtitle: 'Good Morning',
          title: 'User',
          subtitleStyle: textStyle.body.pLBody14,
          titleStyle: textStyle.body.pMBody20,
          appBarBg: color.bgColors.transparent,
          actions: [
            IconButton(
              onPressed: () {},
              icon: icon.icBell.svg(width: 24, height: 24),
            ),
            IconButton(
              onPressed: () {},
              icon: icon.icMicrophone2.svg(width: 24, height: 24),
            ),
          ],
        ),
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      _dayAbbr(now.weekday),
                      style: textStyle.heading.sfBHead48
                          .copyWith(color: Color(0xff616161)),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _monthYear(now),
                          style: textStyle.body.sfMBody20
                              .copyWith(color: greyText),
                        ),
                        Text(
                          _dayName(now.weekday),
                          style: textStyle.body.sfMBody20
                              .copyWith(color: greyText),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: RichText(
                  text: TextSpan(
                    style: bodyBase,
                    children: [
                      TextSpan(text: 'Good morning, '),
                      WidgetSpan(
                        alignment: PlaceholderAlignment.middle,
                        child: CustomAvatar(
                          size: 22.h,
                          imageUrl: '',
                          onTap: () => widget.router.navigateToAccount(context),
                        ),
                      ),
                      TextSpan(text: ' '),
                      TextSpan(text: 'Alexa', style: boldDark),
                      TextSpan(text: ' You have '),
                      WidgetSpan(
                        alignment: PlaceholderAlignment.middle,
                        child: icon.icCalendar.svg(width: 16.w, height: 16.h),
                      ),
                      TextSpan(text: ' '),
                      TextSpan(text: '3 meetings', style: boldDark),
                      TextSpan(text: ', '),
                      WidgetSpan(
                        alignment: PlaceholderAlignment.middle,
                        child: icon.icDoneNew.svg(width: 16.w, height: 16.h),
                      ),
                      TextSpan(text: ' '),
                      TextSpan(text: '3 tasks', style: boldDark),
                      TextSpan(text: ' and '),
                      WidgetSpan(
                        alignment: PlaceholderAlignment.middle,
                        child: icon.icWalk.svg(width: 16.w, height: 16.h),
                      ),
                      TextSpan(text: ' '),
                      TextSpan(text: '10k steps', style: boldDark),
                      TextSpan(
                          text: ' to complete. You\'re mostly free after '),
                      TextSpan(text: '4 pm', style: boldDark),
                      TextSpan(text: ' and can call '),
                      WidgetSpan(
                        alignment: PlaceholderAlignment.middle,
                        child: icon.icTelephone.svg(width: 16.w, height: 16.h),
                      ),
                      TextSpan(text: ' '),
                      TextSpan(text: 'your Mom', style: boldDark),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 40.h),
              Expanded(
                child: GestureDetector(
                  onTap: () {},
                  child: image.flowerFrame.image(
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 16.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _HomeActionButton(
                      onTap: () {},
                      child: icon.icKeyboard.svg(width: 24.w, height: 24.h),
                    ),
                    _HomeActionButton(
                      onTap: () => showModalBottomSheet(
                        context: context,
                        builder: (sheetContext) => VoiceAssistantSheet(
                          sheetContext: sheetContext,
                        ),
                      ),
                      child: icon.icVoice.svg(width: 24.w, height: 24.h),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HomeActionButton extends StatelessWidget {
  const _HomeActionButton({required this.onTap, required this.child});

  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 60.w,
        height: 60.h,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Color(0xFFEEEEEE),
        ),
        child: Center(child: child),
      ),
    );
  }
}
