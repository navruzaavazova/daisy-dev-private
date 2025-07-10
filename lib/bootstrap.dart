import 'package:common_base/common_base.dart';
import 'package:daisy_ai/app.dart';
import 'package:firebase_core/firebase_core.dart';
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
  runApp(
    App(
      coreDiModule: coreDiModule,
    ),
  );
}
