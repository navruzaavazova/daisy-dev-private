import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class GoogleCalendarScreen extends StatefulWidget {
  const GoogleCalendarScreen({super.key, required this.router});
  final GoogleCalendarRouter router;

  @override
  State<GoogleCalendarScreen> createState() => _GoogleCalendarScreenState();
}

class _GoogleCalendarScreenState extends State<GoogleCalendarScreen> {
  @override
  void initState() {
    super.initState();
    context.read<GoogleAuthBloc>().add(CheckGoogleAuthStatus());
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final asset = Assets.icons;
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        elevation: 0,
        automaticallyImplyLeading: false,
        backgroundColor: color.bgColors.bgWarmBlack,
        title: GestureDetector(
          onTap: () => widget.router.back(context),
          child: asset.backMain.svg(
            width: 17.w,
            height: 14.h,
          ),
        ),
      ),
      backgroundColor: color.bgColors.bgWarmBlack,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 20.h,
          ),
          child: BlocBuilder<GoogleAuthBloc, GoogleAuthState>(
            builder: (context, state) {
              if (state.status.isLoading) {
                return Center(child: CircularProgressIndicator());
              }

              if (state.isAuthorized == false || state.isAuthorized == null) {
                return Center(
                  child: CustomButton(
                    buttonColor: color.button.bgPrimary.withValues(
                      alpha: 0.5,
                    ),
                    width: double.infinity,
                    height: 40.h,
                    borderRadius: 15.r,
                    child: Text(
                      "Connect Google Calendar",
                      style: textStyle.body.rBody12,
                    ),
                    onPressed: () async {
                      final code = await GoogleAuthService()
                          .signInAndAuthorizeCalendar();
                      if (code != null) {
                        context
                            .read<GoogleAuthBloc>()
                            .add(CompleteGoogleAuth(code));
                      }
                    },
                  ),
                );
              }

              // --------- ВОТ ЭТА ЧАСТЬ — ГЛАВНОЕ!!! -----------

              WidgetsBinding.instance.addPostFrameCallback((_) {
                context
                    .read<GoogleCalendarSyncBloc>()
                    .add(LoadSyncStatusEvent());
              });

              // ---------------------------------------------------

              return BlocConsumer<GoogleCalendarSyncBloc,
                  GoogleCalendarSyncState>(
                listener: (context, state) {
                  if (state.status.isSuccess) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          state.syncEnabled == true
                              ? "Synchronization enabled"
                              : "Synchronization disabled",
                        ),
                        behavior: SnackBarBehavior.floating,
                        backgroundColor: Colors.green,
                      ),
                    );
                  }

                  if (state.status.isError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Synchronization failed"),
                        behavior: SnackBarBehavior.floating,
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
                builder: (context, syncState) {
                  if (syncState.status.isLoading) {
                    return Center(child: CircularProgressIndicator());
                  }

                  if (syncState.calendarId == null) {
                    return GoogleCalendarsList(); // экраны выбора календаря
                  }

                  return GoogleCalendarsSync(
                      state: syncState); // экран синхронизации
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
