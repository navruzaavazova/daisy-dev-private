import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/tasks/steps/title_step_widget.dart';
import 'package:flow_engine/features/tasks/task_flow_data.dart';
import 'package:flow_engine/features/tasks/task_flow_definition.dart';
import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/flow_step.dart';
import 'package:flow_engine/step_registry.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Отчёт тестеров: «ABC DEF» — галки нет, «ABC DEF G» — есть,
/// «ABCDEFGHIJKLM» — нет при любой длине. Задачи требовали трёх слов, и со
/// стороны это выглядело как случайность. Встречи и отдых уже давно
/// принимали одно слово.
void main() {
  late StepSubmitController submit;
  late StreamController<String> voice;

  setUp(() {
    submit = StepSubmitController()..setActiveStep(const TitleStep().id);
    voice = StreamController<String>.broadcast();
  });

  tearDown(() async {
    submit.dispose();
    await voice.close();
  });

  Future<void> pumpStep(WidgetTester tester, {Map<String, Object> extras = const {}}) async {
    final ctx = FlowStepContext(
      step: const TitleStep(),
      data: const TaskData(),
      config: StepConfig(question: 'What needs doing?', extras: extras),
      onSubmit: (_, {source = InputSource.keyboard}) {},
      onBack: () {},
      submitController: submit,
      voiceTranscripts: voice.stream,
    );
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(375, 812),
        builder: (context, _) => MaterialApp(
          theme: ThemeData(extensions: [greenThemeExtension]),
          home: Scaffold(body: TitleStepWidget(ctx: ctx)),
        ),
      ),
    );
    await tester.pump(); // initStepSubmit привязывается после первого кадра
  }

  Future<void> type(WidgetTester tester, String text) async {
    await tester.enterText(find.byType(TextField), text);
    await tester.pump();
  }

  group('галка «Готово» на заголовке задачи', () {
    testWidgets('два слова — достаточно', (tester) async {
      await pumpStep(tester);
      await type(tester, 'ABC DEF');
      expect(submit.canSubmit, isTrue);
    });

    testWidgets('одно длинное слово — достаточно', (tester) async {
      await pumpStep(tester);
      await type(tester, 'ABCDEFGHIJKLM');
      expect(submit.canSubmit, isTrue);
    });

    testWidgets('одно короткое слово — достаточно', (tester) async {
      await pumpStep(tester);
      await type(tester, 'Laundry');
      expect(submit.canSubmit, isTrue);
    });

    testWidgets('пробелы — это не заголовок', (tester) async {
      await pumpStep(tester);
      await type(tester, '   ');
      expect(submit.canSubmit, isFalse);
    });

    testWidgets('флоу по-прежнему может поднять порог через minWords', (tester) async {
      await pumpStep(tester, extras: {'minWords': 3});
      await type(tester, 'ABC DEF');
      expect(submit.canSubmit, isFalse);
      await type(tester, 'ABC DEF G');
      expect(submit.canSubmit, isTrue);
    });
  });

  group('голосовой ввод', () {
    testWidgets('пока заголовок допечатывается, подтвердить нельзя', (tester) async {
      await pumpStep(tester);
      voice.add('Call mom about dinner');
      await tester.pump(); // транскрипт дошёл
      await tester.pump(const Duration(milliseconds: 100)); // напечатано несколько букв

      expect(find.textContaining('Cal'), findsOneWidget);
      expect(submit.canSubmit, isFalse,
          reason: 'иначе тап в этот момент отправит обрывок фразы');

      await tester.pump(const Duration(seconds: 2)); // набор закончился
      expect(find.text('Call mom about dinner'), findsOneWidget);
      expect(submit.canSubmit, isTrue);
    });
  });
}
