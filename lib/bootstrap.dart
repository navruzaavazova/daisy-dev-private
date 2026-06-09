import 'dart:ui';

import 'package:common_base/common_base.dart';
import 'package:daisy_ai/app.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/services.dart';
import 'core_di_module.dart';
import 'firebase_options.dart';
import 'package:flutter/material.dart';
import 'package:main/main.dart';

Future<void> initializeApp({Flavor? flavor}) async {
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
  runApp(
    App(
      coreDiModule: coreDiModule,
    ),
  );
}
