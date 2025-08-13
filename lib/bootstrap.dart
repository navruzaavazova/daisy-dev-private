import 'dart:ui';

import 'package:common_base/common_base.dart';
import 'package:daisy_ai/app.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'firebase_options.dart';
import 'package:flutter/material.dart';

Future<void> initializeApp({Flavor? flavor}) async {
  AppFlavor.flavor = flavor;

  final coreDiModule = CoreDiModule();

  await BaseDiModule.initDi(coreDiModule);

  WidgetsFlutterBinding.ensureInitialized();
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
