import 'package:actions/actions.dart';
import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';
import 'package:family_relationships/family/data/data_source/dashboard_remote_data_source.dart';
import 'package:family_relationships/family/data/data_source/event_actions_remote_data_source.dart';
import 'package:family_relationships/family/data/repository/dashboard_repository_impl.dart';
import 'package:family_relationships/family/data/store/meet_up_calendar_store.dart';
import 'package:family_relationships/family/domain/repository/dashboard_repository.dart';
import 'package:family_relationships/family/domain/use_case/get_dashboard_use_case.dart';
import 'package:family_relationships/family/presentation/bloc/dashboard/dashboard_bloc.dart';
import 'package:family_relationships/family/data/data_source/groups_remote_data_source.dart';
import 'package:family_relationships/family/data/data_source/meet_up_remote_data_source.dart';
import 'package:family_relationships/family/data/repository/event_actions_repository_impl.dart';
import 'package:family_relationships/family/data/repository/groups_repository_impl.dart';
import 'package:family_relationships/family/data/repository/meet_up_repository_impl.dart';
import 'package:family_relationships/family/domain/repository/event_actions_repository.dart';
import 'package:family_relationships/family/domain/repository/groups_repository.dart';
import 'package:family_relationships/family/domain/repository/meet_up_repository.dart';
import 'package:family_relationships/family/domain/use_case/complete_event_use_case.dart';
import 'package:family_relationships/family/domain/use_case/get_group_members_use_case.dart';
import 'package:family_relationships/family/domain/use_case/get_group_statistics_use_case.dart';
import 'package:family_relationships/family/domain/use_case/get_groups_use_case.dart';
import 'package:family_relationships/family/domain/use_case/log_interaction_use_case.dart';
import 'package:family_relationships/family/domain/use_case/submit_meet_up_use_case.dart';
import 'package:family_relationships/family/presentation/bloc/event_detail/event_detail_bloc.dart';
import 'package:family_relationships/family/presentation/bloc/groups/group_members_bloc.dart';
import 'package:family_relationships/family/presentation/bloc/groups/group_statistics_bloc.dart';
import 'package:family_relationships/family/presentation/bloc/groups/groups_bloc.dart';
import 'package:family_relationships/family/presentation/bloc/plan_meet_up/plan_meet_up_bloc.dart';
import 'package:network/network.dart';

class FamilyDiModule extends BaseDiModule {
  const FamilyDiModule();

  @override
  void initModule(GetIt getIt) {
    getIt.registerFactory<GroupsRemoteDataSource>(
      () => GroupsRemoteDataSource(apiService: getIt<ApiService>()),
    );

    getIt.registerFactory<GroupsRepository>(
      () => GroupsRepositoryImpl(
        remoteDataSource: getIt<GroupsRemoteDataSource>(),
      ),
    );

    getIt.registerFactory<GetGroupsUseCase>(
      () => GetGroupsUseCase(repository: getIt<GroupsRepository>()),
    );

    getIt.registerFactory<GetGroupMembersUseCase>(
      () => GetGroupMembersUseCase(repository: getIt<GroupsRepository>()),
    );

    getIt.registerFactory<GetGroupStatisticsUseCase>(
      () => GetGroupStatisticsUseCase(repository: getIt<GroupsRepository>()),
    );

    getIt.registerFactory<GroupsBloc>(
      () => GroupsBloc(getGroupsUseCase: getIt<GetGroupsUseCase>()),
    );

    getIt.registerFactory<GroupMembersBloc>(
      () => GroupMembersBloc(
        getGroupMembersUseCase: getIt<GetGroupMembersUseCase>(),
      ),
    );

    getIt.registerFactory<GroupStatisticsBloc>(
      () => GroupStatisticsBloc(
        getGroupStatisticsUseCase: getIt<GetGroupStatisticsUseCase>(),
      ),
    );

    getIt.registerFactory<MeetUpRemoteDataSource>(
      () => MeetUpRemoteDataSource(apiService: getIt<ApiService>()),
    );

    getIt.registerFactory<MeetUpRepository>(
      () => MeetUpRepositoryImpl(
        remoteDataSource: getIt<MeetUpRemoteDataSource>(),
      ),
    );

    getIt.registerFactory<SubmitMeetUpUseCase>(
      () => SubmitMeetUpUseCase(repository: getIt<MeetUpRepository>()),
    );

    getIt.registerFactory<PlanMeetUpBloc>(
      () => PlanMeetUpBloc(
        submitMeetUpUseCase: getIt<SubmitMeetUpUseCase>(),
      ),
    );

    getIt.registerFactory<MeetUpCalendarStore>(
      () => MeetUpCalendarStore(
        localStorage: getIt<LocalStorage>(),
        syncStore: getIt<CalendarSyncStore>(),
      ),
    );

    getIt.registerFactory<DashboardRemoteDataSource>(
      () => DashboardRemoteDataSource(apiService: getIt<ApiService>()),
    );

    getIt.registerFactory<DashboardRepository>(
      () => DashboardRepositoryImpl(
        remoteDataSource: getIt<DashboardRemoteDataSource>(),
      ),
    );

    getIt.registerFactory<GetDashboardUseCase>(
      () => GetDashboardUseCase(repository: getIt<DashboardRepository>()),
    );

    getIt.registerFactory<DashboardBloc>(
      () => DashboardBloc(getDashboardUseCase: getIt<GetDashboardUseCase>()),
    );

    getIt.registerFactory<EventActionsRemoteDataSource>(
      () => EventActionsRemoteDataSource(apiService: getIt<ApiService>()),
    );

    getIt.registerFactory<EventActionsRepository>(
      () => EventActionsRepositoryImpl(
        remoteDataSource: getIt<EventActionsRemoteDataSource>(),
      ),
    );

    getIt.registerFactory<CompleteEventUseCase>(
      () => CompleteEventUseCase(repository: getIt<EventActionsRepository>()),
    );

    getIt.registerFactory<LogInteractionUseCase>(
      () => LogInteractionUseCase(repository: getIt<EventActionsRepository>()),
    );

    // Load + delete reuse the shared `actions` events use cases (registered by
    // EventsDiModule at the root scope); complete uses the family POST contract.
    getIt.registerFactory<EventDetailBloc>(
      () => EventDetailBloc(
        getEventUseCase: getIt<GetEventUseCase>(),
        completeEventUseCase: getIt<CompleteEventUseCase>(),
        deleteEventUseCase: getIt<DeleteEventUseCase>(),
        logInteractionUseCase: getIt<LogInteractionUseCase>(),
        calendarService: getIt<AppleCalendarService>(),
        calendarStore: getIt<MeetUpCalendarStore>(),
      ),
    );
  }
}
