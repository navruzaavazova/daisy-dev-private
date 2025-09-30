import 'package:actions/actions.dart';
import 'package:ai_assistant/ai_assistant.dart';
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
          create: (context) => CategoryStatsBloc(
            categoryStatsUseCase: diModule.get<CategoryStatsUseCase>(),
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
          create: (context) => VoiceRecordBloc(
              // startRecordUseCase: diModule.get<StartRecordUseCase>(),
              // stopRecordUseCase: diModule.get<StopRecordUseCase>(),
              // getAmplitudeUseCase: diModule.get<GetAmplitudeUseCase>(),
              ),
        ),
      ],
      child: child,
    );
  }
}
