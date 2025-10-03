import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';

class CalendarDiModule extends BaseDiModule {
  const CalendarDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<CalendarLocalDataSource>(
      () => CalendarLocalDataSource(
        localStorage: getIt<LocalStorage>(),
      ),
    );

    getIt.registerFactory<AppleCalendarService>(
      () => AppleCalendarService(),
    );

    getIt.registerFactory<CalendarRepository>(
      () => CalendarRepositoryImpl(
        calendarLocalDataSource: getIt<CalendarLocalDataSource>(),
        appleCalendarService: getIt<AppleCalendarService>(),
      ),
    );

    getIt.registerFactory<SaveCalendarUseCase>(
      () => SaveCalendarUseCase(
        repository: getIt<CalendarRepository>(),
      ),
    );
    getIt.registerFactory<GetCalendarsUseCase>(
      () => GetCalendarsUseCase(
        repository: getIt<CalendarRepository>(),
      ),
    );
    getIt.registerFactory<AddEventsUseCase>(
      () => AddEventsUseCase(
        repository: getIt<CalendarRepository>(),
      ),
    );
    getIt.registerFactory<GetEventsUseCase>(
      () => GetEventsUseCase(
        repository: getIt<CalendarRepository>(),
      ),
    );
    getIt.registerFactory<EditEventUseCase>(
      () => EditEventUseCase(
        repository: getIt<CalendarRepository>(),
      ),
    );
    getIt.registerFactory<DeleteAppleEventUseCase>(
      () => DeleteAppleEventUseCase(
        repository: getIt<CalendarRepository>(),
      ),
    );

    getIt.registerFactory<GetAppleEventsBloc>(
      () => GetAppleEventsBloc(
        getEventsUseCase: getIt<GetEventsUseCase>(),
      ),
    );
    getIt.registerFactory<AddAppleEventBloc>(
      () => AddAppleEventBloc(
        addEventsUseCase: getIt<AddEventsUseCase>(),
      ),
    );
    getIt.registerFactory<EditAppleCalendarBloc>(
      () => EditAppleCalendarBloc(
        editAppleCalendarUseCase: getIt<EditEventUseCase>(),
        deleteAppleCalendarUseCase: getIt<DeleteAppleEventUseCase>(),
      ),
    );
  }
}
