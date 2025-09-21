import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:daisy_ai/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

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
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MediaQuery.withNoTextScaling(
          child: BlocScope(
            diModule: CoreDiModule(),
            child: MaterialApp.router(
              localizationsDelegates: AppLocalizations.delegates,
              supportedLocales: AppLocalizations.supportedLocales,
              debugShowCheckedModeBanner: false,
              routerDelegate: AutoRouterDelegate(delegate.controller),
              theme: ThemeData(
                extensions: [greenThemeExtension],
              ),
              routeInformationProvider: _appRouter.routeInfoProvider(),
              routeInformationParser: _appRouter.defaultRouteParser(),
            ),
          ),
        );
      },
    );
  }
}
