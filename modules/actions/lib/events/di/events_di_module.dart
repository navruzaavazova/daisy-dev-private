import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class EventsDiModule extends BaseDiModule {
  const EventsDiModule();
  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<EventsRemoteDataSource>(
      () => EventsRemoteDataSource(
        apiService: getIt<ApiService>(),
      ),
    );

    getIt.registerFactory<EventsRepository>(
      () => EventsRepositoryImpl(
        eventsRemoteDataSource: getIt<EventsRemoteDataSource>(),
      ),
    );

    getIt.registerFactory<CreateEventUseCase>(
      () => CreateEventUseCase(
        repository: getIt<EventsRepository>(),
      ),
    );
    getIt.registerFactory<DeleteEventUseCase>(
      () => DeleteEventUseCase(
        repository: getIt<EventsRepository>(),
      ),
    );
    getIt.registerFactory<GetEventUseCase>(
      () => GetEventUseCase(
        repository: getIt<EventsRepository>(),
      ),
    );
    getIt.registerFactory<GetEventsListUseCase>(
      () => GetEventsListUseCase(
        repository: getIt<EventsRepository>(),
      ),
    );
    getIt.registerFactory<PatchEventUseCase>(
      () => PatchEventUseCase(
        repository: getIt<EventsRepository>(),
      ),
    );
     getIt.registerFactory<PutEventUseCase>(
      () => PutEventUseCase(
        repository: getIt<EventsRepository>(),
      ),
    );

    getIt.registerFactory<GetEventsListBloc>(
      () => GetEventsListBloc(
        getEventsListUseCase: getIt<GetEventsListUseCase>(),
      ),
    );
    getIt.registerFactory<CreateEventBloc>(
      () => CreateEventBloc(
        createEventUseCase: getIt<CreateEventUseCase>(),
      ),
    );
    getIt.registerFactory<EditRemoveEventBloc>(
      () => EditRemoveEventBloc(
        putEventUseCase: getIt<PutEventUseCase>(),
        deleteEventUseCase: getIt<DeleteEventUseCase>(),
      ),
    );
  }
}
