import 'package:common_base/common_base.dart';
import 'package:daisy_ai/app.dart';
import 'package:flutter/material.dart';

Future<void> initializeApp({Flavor? flavor}) async {
  AppFlavor.flavor = flavor;

  final coreDiModule = CoreDiModule();

  await BaseDiModule.initDi(coreDiModule);

  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    App(
      coreDiModule: coreDiModule,
    ),
  );
}
