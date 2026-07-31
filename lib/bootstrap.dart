import 'dart:async';
import 'dart:ui';

import 'package:common_base/common_base.dart';
import 'package:daisy_ai/app.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'core_di_module.dart';
import 'firebase_options.dart';
import 'package:flutter/material.dart';
import 'package:main/main.dart';

Future<void> initializeApp({Flavor? flavor}) async {
  // Run the whole bootstrap (binding init + runApp) inside one guarded zone so
  // uncaught async errors are captured. Wrapping only runApp would leave the
  // binding initialized in a different zone and trip Flutter's zone assertion.
  await runZonedGuarded(
    () async {
      AppFlavor.flavor = flavor;
      WidgetsFlutterBinding.ensureInitialized();

      // TEMP diagnostic: confirms whether --dart-define-from-file landed.
      // Expect length ~150 when the flag is wired. 0 means the build did not
      // see it. Remove once secrets are confirmed working.
      // ignore: avoid_print
      print('[secrets] OPENAI_API_KEY length: '
          '${const String.fromEnvironment('OPENAI_API_KEY').length}');

      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
      ]);

      final coreDiModule = CoreDiModule();

      await BaseDiModule.initDi(coreDiModule);

      FlowEngineBootstrap.initialize(GetIt.instance);

      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );

      FlutterError.onError = (errorDetails) {
        FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
      };
      // Pass all uncaught asynchronous errors that aren't handled by the Flutter framework to Crashlytics
      PlatformDispatcher.instance.onError = (error, stack) {
        FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
        return true;
      };

      // In release, replace Flutter's default grey error box with a friendly
      // fallback so a widget that throws during build never shows users a
      // broken screen. Debug keeps the informative red error for developers.
      if (kReleaseMode) {
        ErrorWidget.builder = (details) => const _AppErrorFallback();
      }

      runApp(
        App(
          coreDiModule: coreDiModule,
        ),
      );
    },
    (error, stack) {
      // Errors that escape to the zone (e.g. from un-awaited futures) land here
      // rather than crashing silently.
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    },
  );
}

/// Self-contained fallback shown by [ErrorWidget.builder] when a widget throws
/// during build. Must not assume Material/Directionality ancestors — it can
/// render before (or in place of) [MaterialApp].
class _AppErrorFallback extends StatelessWidget {
  const _AppErrorFallback();

  @override
  Widget build(BuildContext context) {
    return const Directionality(
      textDirection: TextDirection.ltr,
      child: ColoredBox(
        color: Color(0xFFF5F5F5),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'Something went wrong here.\nPlease try again.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF6B6B6B),
                fontSize: 16,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
