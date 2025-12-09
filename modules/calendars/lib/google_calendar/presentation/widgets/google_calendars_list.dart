import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class GoogleCalendarsList extends StatefulWidget {
  const GoogleCalendarsList({super.key});

  @override
  State<GoogleCalendarsList> createState() => _GoogleCalendarsListState();
}

class _GoogleCalendarsListState extends State<GoogleCalendarsList> {
  @override
  void initState() {
    super.initState();
    context.read<GoogleCalendarsBloc>().add(SetGoogleCalendarsEvent());
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    return BlocBuilder<GoogleCalendarsBloc, GoogleCalendarsState>(
      builder: (context, state) {
        final color = context.themes.colors.button;

        if (state.status.isLoading) {
          return Center(
            child: CircularProgressIndicator(
              color: color.bgSecondary,
            ),
          );
        }

        return ListView.builder(
          itemCount: state.calendars?.length ?? 0,
          itemBuilder: (context, index) {
            final item = state.calendars?[index];
            return ListTile(
              title: Text(
                item?.summary ?? 'No Title',
                style: textStyle.body.mBody14,
              ),
              onTap: () {
                context.read<GoogleCalendarSyncBloc>().add(
                      SelectCalendarEvent(item?.id ?? "No id"),
                    );
              },
            );
          },
        );
      },
    );
  }
}
