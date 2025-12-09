import 'package:calendars/google_calendar/presentation/bloc/google_calendar_sync_bloc.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class GoogleCalendarsSync extends StatelessWidget {
  const GoogleCalendarsSync({super.key, required this.state});
  final GoogleCalendarSyncState state;


  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Choosen calendar: ${state.calendarId}",
          style: textStyle.body.mBody14,
        ),

        SizedBox(height: 20.h),

        // -----------------------------------------------------------------
        //  КНОПКА ЗАВИСИТ ОТ syncEnabled
        // -----------------------------------------------------------------

        if (state.syncEnabled == false)
          CustomButton(
            onPressed: () {
              context.read<GoogleCalendarSyncBloc>().add(SyncCalendarEvent());
            },
            width: double.infinity,
            height: 40.h,
            borderRadius: 15.r,
            buttonColor: color.button.bgPrimary.withValues(alpha: 0.5),
            child: Text(
              "Synchronization ON",
              style: textStyle.body.rBody12,
            ),
          ),

        if (state.syncEnabled == true)
          CustomButton(
            onPressed: () {
              context.read<GoogleCalendarSyncBloc>().add(UnsyncCalendarEvent());
            },
            width: double.infinity,
            height: 40.h,
            borderRadius: 15.r,
            buttonColor: Colors.red.withValues(alpha: 0.5),
            child: Text(
              "Synchronization OFF",
              style: textStyle.body.rBody12,
            ),
          ),

        SizedBox(height: 10.h),

        // Loading indicator
        if (state.status.isLoading)
          Padding(
            padding: EdgeInsets.only(top: 20.h),
            child: CircularProgressIndicator(),
          ),
      ],
    );
  }
}
