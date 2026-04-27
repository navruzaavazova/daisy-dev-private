import 'package:account/account.dart';
import 'package:actions/actions.dart';
import 'package:ai_assistant/ai_assistant.dart';
import 'package:auth/auth.dart';
import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class BlocScope extends StatelessWidget {
  const BlocScope({
    required this.child,
    super.key,
    required this.diModule,
  });
  final Widget child;
  final CoreDiModule diModule;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => DailyStatsBloc(
            dailyStatsUseCase: diModule.get<DailyStatsUseCase>(),
          ),
        ),
        BlocProvider(
          create: (context) => BalanceStatsBloc(
            balanceStatsUseCase: diModule.get<BalanceStatsUseCase>(),
          ),
        ),
        BlocProvider(
          create: (context) => SummaryStatsBloc(
            summaryStatsUseCase: diModule.get<SummaryStatsUseCase>(),
          ),
        ),
        BlocProvider(
          create: (context) => GetEventsListBloc(
            getEventsListUseCase: diModule.get<GetEventsListUseCase>(),
          ),
        ),
        BlocProvider(
          create: (context) => VoiceCrudBloc(
            voiceCrudUseCase: diModule.get<VoiceCrudUseCase>(),
          ),
        ),
        BlocProvider(
          create: (context) => TextCrudBloc(
            textCrudUseCase: diModule.get<TextCrudUseCase>(),
          ),
        ),
        BlocProvider(
          create: (context) => GetSubCategoriesBloc(
            subCategoryUseCase: diModule.get<SubCategoryUseCase>(),
          ),
        ),
        BlocProvider(
          create: (context) => EditAppleCalendarBloc(
            editAppleCalendarUseCase: diModule.get<EditEventUseCase>(),
            deleteAppleCalendarUseCase: diModule.get<DeleteAppleEventUseCase>(),
          ),
        ),
        BlocProvider(
          create: (context) => GetAppleEventsBloc(
            getEventsUseCase: diModule.get<GetEventsUseCase>(),
          ),
        ),
        BlocProvider(
          create: (context) => AddAppleEventBloc(
            addEventsUseCase: diModule.get<AddEventsUseCase>(),
          ),
        ),
        BlocProvider(
          create: (context) => VoiceRecordBloc(
              // startRecordUseCase: diModule.get<StartRecordUseCase>(),
              // stopRecordUseCase: diModule.get<StopRecordUseCase>(),
              // getAmplitudeUseCase: diModule.get<GetAmplitudeUseCase>(),
              ),
        ),
        BlocProvider(
          create: (context) => diModule.get<CreateEventBloc>(),
        ),
        BlocProvider(
          create: (context) => diModule.get<GetEventsListBloc>(),
        ),
        BlocProvider(
          create: (context) => diModule.get<VerifyTokenBloc>(),
        ),
        BlocProvider(
          create: (context) => diModule.get<AiInsightsBloc>(),
        ),
        BlocProvider(
          create: (context) => diModule.get<GetActivitiesBloc>(),
        ),
        BlocProvider(
          create: (context) => diModule.get<GetHealthStatsBloc>(),
        ),
        BlocProvider(
          create: (context) => diModule.get<GetSubCategoryStatsBloc>(),
        ),
        BlocProvider(
          create: (context) => diModule.get<CategoryStatsBloc>(),
        ),
        BlocProvider(
          create: (context) => diModule.get<GetProfileInfoBloc>(),
        ),
      ],
      child: child,
    );
  }
}
