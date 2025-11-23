import 'dart:io';
import 'package:actions/actions.dart';
import 'package:calendars/calendars.dart';
import 'package:device_calendar/device_calendar.dart';

class AppleSyncService {
  AppleSyncService({
    required this.eventsBloc,
    required this.appleBloc,
    required this.createBloc,
  });

  final GetEventsListBloc eventsBloc;
  final GetAppleEventsBloc appleBloc;
  final CreateEventBloc createBloc;

  Future<void> syncAppleEvents() async {
    if (!Platform.isIOS) {
      return;
    }

    final DeviceCalendarPlugin _plugin = DeviceCalendarPlugin();
    final now = DateTime.now();

    final hasPermissions = await _plugin.hasPermissions();
    if (hasPermissions.data != true) {
      final result = await _plugin.requestPermissions();

      if (result.data != true) {
        return;
      }
    }

    final calendarsRes = await _plugin.retrieveCalendars();
    final calendars = calendarsRes.data ?? [];

    if (calendars.isEmpty) {
      return;
    }

    final defaultCalendar = calendars.firstWhere(
      (c) => c.isDefault == true,
    );

    final calendarId = defaultCalendar.id;

    // 4️⃣ Получаем ивенты из бэкенда
    eventsBloc.add(const FetchEventsListEvent(
      isSyncWithAppleCalendar: true,
    ));

    final backendState = await eventsBloc.stream.firstWhere(
      (s) => s.status.isSuccess || s.status.isError,
    );
    if (backendState.status.isError) {
      return;
    }

    final backendEvents = backendState.eventsList?.results ?? [];

    appleBloc.add(SetGetAppleEventsEvent(
      calendarId: calendarId,
      from: now.subtract(
        const Duration(
          days: 1,
        ),
      ),
      to: now.add(
        const Duration(
          days: 15,
        ),
      ),
    ));

    final appleState = await appleBloc.stream.firstWhere(
      (s) => s.status.isSuccess || s.status.isError,
    );
    if (appleState.status.isError) {
      return;
    }

    final appleEvents = appleState.events ?? [];

    final backendIds = backendEvents.map((e) => e.customEventId).toSet();
    final appleIds = appleEvents.map((e) => e.id).toSet();
    final missingIds = appleIds.difference(backendIds);

    for (final ev in appleEvents.where((e) => missingIds.contains(e.id))) {
      createBloc.add(
        SetCreateEventEvent(
          customId: ev.id,
          title: ev.title,
          description: "From Apple Calendar",
          category: 1,
          source: "apple_calendar",
          startDate: ev.startTime,
          endDate: ev.endTime,
          status: "in_progress",
          relatedPeople: [],
          isAppleSync: true,
          isGoogleSync: false,
        ),
      );
    }
  }
}
