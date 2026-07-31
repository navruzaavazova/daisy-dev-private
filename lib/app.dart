import 'package:account/account.dart';
import 'package:actions/actions.dart';
import 'package:ai_assistant/ai_assistant.dart';
import 'package:auth/auth.dart';
import 'package:auto_route/auto_route.dart';
import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';
import 'package:daisy_ai/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:main/main.dart';
import 'package:navigation/navigation.dart';
import 'package:subscription/subscription.dart';

import 'core_di_module.dart';

class App extends StatefulWidget {
  const App({
    required this.coreDiModule,
    super.key,
  });

  final CoreDiModule coreDiModule;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> with WidgetsBindingObserver {
  late final AppRouter _appRouter;

  @override
  void initState() {
    super.initState();
    _appRouter = widget.coreDiModule.get<AppRouter>();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final delegate = _appRouter.delegate();
    final module = widget.coreDiModule;
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MediaQuery.withNoTextScaling(
          child: DiScopeWidget(
            module: module,
            child: MultiBlocProvider(
              providers: [
                BlocProvider(
                  create: (context) => module.get<DailyStatsBloc>(),
                ),
                BlocProvider(
                  create: (context) => module.get<BalanceStatsBloc>(),
                ),
                BlocProvider(
                  create: (context) => module.get<SummaryStatsBloc>(),
                ),
                BlocProvider(
                  create: (context) => module.get<GetEventsListBloc>(),
                ),
                BlocProvider(
                  create: (context) => module.get<VoiceCrudBloc>(),
                ),
                BlocProvider(
                  create: (context) => module.get<TextCrudBloc>(),
                ),
                BlocProvider(
                  create: (context) => module.get<GetSubCategoriesBloc>(),
                ),
                BlocProvider(
                  create: (context) => module.get<EditAppleCalendarBloc>(),
                ),
                BlocProvider(
                  create: (context) => module.get<GetAppleEventsBloc>(),
                ),
                BlocProvider(
                  create: (context) => module.get<AddAppleEventBloc>(),
                ),
                BlocProvider(
                  create: (context) => module.get<CreateEventBloc>(),
                ),
                BlocProvider(
                  create: (context) => module.get<CreateEventBloc>(),
                ),
                BlocProvider(
                  create: (context) => module.get<GetEventsListBloc>(),
                ),
                BlocProvider(
                  create: (context) => module.get<AiInsightsBloc>(),
                ),
                BlocProvider(
                  create: (context) => module.get<GetActivitiesBloc>(),
                ),
                BlocProvider(
                  create: (context) => module.get<GetHealthStatsBloc>(),
                ),
                BlocProvider(
                  create: (context) => module.get<GetSubCategoryStatsBloc>(),
                ),
                BlocProvider(
                  create: (context) => module.get<CategoryStatsBloc>(),
                ),
                BlocProvider(
                  create: (context) => module.get<GetProfileInfoBloc>(),
                ),
                BlocProvider(
                  create: (context) => module.get<SignUpFormBloc>(),
                ),
                BlocProvider(
                  create: (context) => module.get<HomeSummaryBloc>(),
                ),
                BlocProvider(
                  // lazy: false — блок должен подписаться на сигнал сессии
                  // сразу, а не при первом чтении с экрана.
                  lazy: false,
                  create: (context) => module.get<RevenueCatBloc>(),
                ),
              ],
              child: MaterialApp.router(
                localizationsDelegates: AppLocalizations.delegates,
                supportedLocales: AppLocalizations.supportedLocales,
                debugShowCheckedModeBanner: false,
                routerDelegate: AutoRouterDelegate(
                  delegate.controller,
                  navigatorObservers: () => [AutoRouteObserver()],
                ),
                theme: ThemeData(
                  // App-wide neutral scaffold background, so screens don't fall
                  // back to Material 3's tinted default surface. Single source
                  // of truth — screens shouldn't set their own backgroundColor.
                  scaffoldBackgroundColor: DaisyThemeColors.bgWeak50,
                  extensions: [greenThemeExtension],
                ),
                routeInformationProvider: _appRouter.routeInfoProvider(),
                routeInformationParser: _appRouter.defaultRouteParser(),
              ),
            ),
          ),
        );
      },
    );
  }
}
