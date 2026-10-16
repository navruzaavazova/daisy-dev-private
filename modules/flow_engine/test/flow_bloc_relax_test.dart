import 'package:bloc_test/bloc_test.dart';
import 'package:flow_engine/features/relax/relax_flow_data.dart';
import 'package:flow_engine/features/relax/relax_flow_definition.dart';
import 'package:flow_engine/features/relax/relax_kind.dart';
import 'package:flow_engine/flow_bloc.dart';
import 'package:flow_engine/flow_event.dart';
import 'package:flow_engine/flow_state.dart';
import 'package:flow_engine/time_range.dart';
import 'package:flutter/material.dart' show TimeOfDay;
import 'package:flutter_test/flutter_test.dart';

void main() {
  const from = TimeOfDay(hour: 9, minute: 0);
  const to = TimeOfDay(hour: 10, minute: 0);

  const submission = RelaxSessionSubmission(
    kind: RelaxKind.passive,
    title: 'Reading',
    timeFrom: from,
    timeTo: to,
  );

  group('RelaxData', () {
    test('missingRequiredStepIds only names steps the definition declares', () {
      final declared = const RelaxFlowDefinition().steps.map((s) => s.id).toSet();
      expect(const RelaxData().missingRequiredStepIds, isNotEmpty);
      expect(
        const RelaxData().missingRequiredStepIds.toSet().difference(declared),
        isEmpty,
      );
    });

    test('a title and times without a kind do not complete the flow', () {
      const data = RelaxData(
        title: 'Reading a book',
        timeFrom: from,
        timeTo: to,
      );
      expect(data.isComplete, isFalse);
      expect(data.copyWith(kind: RelaxKind.passive).isComplete, isTrue);
    });

    test('a missing date does not block completion', () {
      const data = RelaxData(
        title: 'Reading a book',
        timeFrom: from,
        timeTo: to,
        kind: RelaxKind.passive,
      );
      expect(data.date, isNull);
      expect(data.isComplete, isTrue);
    });
  });

  group('FlowBloc<RelaxData>', () {
    FlowBloc<RelaxData> build() => FlowBloc<RelaxData>(definition: const RelaxFlowDefinition());

    test('initial state is FlowIdle', () {
      expect(build().state, isA<FlowIdle<RelaxData>>());
    });

    blocTest<FlowBloc<RelaxData>, FlowState<RelaxData>>(
      'start() emits FlowActive at the title step',
      build: build,
      act: (bloc) => bloc.start(),
      verify: (bloc) {
        final s = bloc.state;
        expect(s, isA<FlowActive<RelaxData>>());
        expect((s as FlowActive<RelaxData>).currentStep, const RelaxTitleStep());
        expect(s.backStack, isEmpty);
      },
    );

    blocTest<FlowBloc<RelaxData>, FlowState<RelaxData>>(
      'title advances to the time range step',
      build: build,
      act: (bloc) async {
        bloc.start();
        await Future<void>.delayed(Duration.zero);
        bloc.add(const StepCompleted('Reading'));
      },
      skip: 1,
      verify: (bloc) {
        final s = bloc.state as FlowActive<RelaxData>;
        expect(s.currentStep, const TimeRangeStep());
        expect(s.collectedData.title, 'Reading');
        expect(s.backStack, [const RelaxTitleStep()]);
      },
    );

    blocTest<FlowBloc<RelaxData>, FlowState<RelaxData>>(
      'the time range advances to the kind summary, not a terminal',
      build: build,
      act: (bloc) async {
        bloc.start();
        await Future<void>.delayed(Duration.zero);
        bloc.add(const StepCompleted('Reading'));
        await Future<void>.delayed(Duration.zero);
        bloc.add(const StepCompleted(TimeRange(from: from, to: to)));
      },
      skip: 2,
      verify: (bloc) {
        final s = bloc.state as FlowActive<RelaxData>;
        expect(s.currentStep, const RelaxKindStep());
        expect(s.collectedData.timeFrom, from);
        expect(s.collectedData.timeTo, to);
      },
    );

    blocTest<FlowBloc<RelaxData>, FlowState<RelaxData>>(
      'the summary submission completes the flow without a confirm step',
      build: build,
      act: (bloc) async {
        bloc.start();
        await Future<void>.delayed(Duration.zero);
        bloc.add(const StepCompleted('Reading'));
        await Future<void>.delayed(Duration.zero);
        bloc.add(const StepCompleted(TimeRange(from: from, to: to)));
        await Future<void>.delayed(Duration.zero);
        bloc.add(const StepCompleted(submission));
      },
      skip: 3,
      verify: (bloc) {
        // No submitter is registered in tests, so FlowBloc completes locally.
        final s = bloc.state;
        expect(s, isA<FlowComplete<RelaxData>>());
        final data = (s as FlowComplete<RelaxData>).finalData;
        expect(data.kind, RelaxKind.passive);
        expect(data.timeFrom, from);
      },
    );

    blocTest<FlowBloc<RelaxData>, FlowState<RelaxData>>(
      'the summary can override the title and times picked earlier',
      build: build,
      act: (bloc) async {
        bloc.startWithData(const RelaxData(
          title: 'Reading',
          timeFrom: from,
          timeTo: to,
        ));
        await Future<void>.delayed(Duration.zero);
        bloc.add(const StepCompleted(RelaxSessionSubmission(
          kind: RelaxKind.hobby,
          title: 'Reading a book',
          timeFrom: TimeOfDay(hour: 18, minute: 0),
          timeTo: TimeOfDay(hour: 19, minute: 30),
        )));
      },
      skip: 1,
      verify: (bloc) {
        final data = (bloc.state as FlowComplete<RelaxData>).finalData;
        expect(data.title, 'Reading a book');
        expect(data.kind, RelaxKind.hobby);
        expect(data.timeFrom, const TimeOfDay(hour: 18, minute: 0));
        expect(data.timeTo, const TimeOfDay(hour: 19, minute: 30));
      },
    );

    blocTest<FlowBloc<RelaxData>, FlowState<RelaxData>>(
      'seedData fills the collected data without leaving the current step',
      build: build,
      act: (bloc) async {
        bloc.start();
        await Future<void>.delayed(Duration.zero);
        bloc.seedData(const RelaxData(
          title: 'Watched youtube',
          timeFrom: from,
          timeTo: to,
        ));
      },
      skip: 1,
      verify: (bloc) {
        // Голос закрыл два шага, но перебрасывать пользователя рано: он должен
        // увидеть распознанное и подтвердить сам.
        final s = bloc.state as FlowActive<RelaxData>;
        expect(s.currentStep, const RelaxTitleStep());
        expect(s.collectedData.title, 'Watched youtube');
        expect(s.collectedData.timeFrom, from);
        expect(s.collectedData.timeTo, to);
      },
    );

    blocTest<FlowBloc<RelaxData>, FlowState<RelaxData>>(
      'a voice preseed with only a title lands on the time range step',
      build: build,
      act: (bloc) => bloc.startWithData(const RelaxData(title: 'Watched youtube')),
      verify: (bloc) {
        // Голос назвал занятие, но не время — спрашиваем ровно недостающее,
        // а шаг заголовка пропускаем.
        final s = bloc.state as FlowActive<RelaxData>;
        expect(s.currentStep, const TimeRangeStep());
        expect(s.collectedData.title, 'Watched youtube');
      },
    );

    blocTest<FlowBloc<RelaxData>, FlowState<RelaxData>>(
      'a voice preseed lands straight on the kind summary',
      build: build,
      act: (bloc) => bloc.startWithData(RelaxData(
        title: 'Reading',
        date: DateTime(2026, 5, 1),
        timeFrom: from,
        timeTo: to,
      )),
      verify: (bloc) {
        final s = bloc.state as FlowActive<RelaxData>;
        expect(s.currentStep, const RelaxKindStep());
        expect(s.collectedData.title, 'Reading');
      },
    );

    blocTest<FlowBloc<RelaxData>, FlowState<RelaxData>>(
      'a spoken label alone does not complete the flow',
      build: build,
      act: (bloc) async {
        bloc.startWithData(const RelaxData(
          title: 'Reading',
          timeFrom: from,
          timeTo: to,
        ));
        await Future<void>.delayed(Duration.zero);
        bloc.add(const StepCompleted('Reading', source: InputSource.voice));
      },
      skip: 1,
      verify: (bloc) {
        // The summary step is last, so FlowBloc would terminate on any accepted
        // payload — validation is what stops a bare label with no kind from
        // finalizing the flow.
        final s = bloc.state as FlowFailed<RelaxData>;
        expect(s.reason, 'Pick a category to continue');
        expect(s.recoveryStep, const RelaxKindStep());
        expect(s.partialData.kind, isNull);
      },
    );

    blocTest<FlowBloc<RelaxData>, FlowState<RelaxData>>(
      'a reversed range is an overnight session, not a validation failure',
      build: build,
      act: (bloc) async {
        bloc.start();
        await Future<void>.delayed(Duration.zero);
        bloc.add(const StepCompleted('Reading'));
        await Future<void>.delayed(Duration.zero);
        // 10:00 -> 09:00 used to fail here. It reads as "ends the next
        // morning", and the submitter has always moved the end onto the
        // following day — only this check stood in the way.
        bloc.add(const StepCompleted(TimeRange(from: to, to: from)));
      },
      skip: 2,
      verify: (bloc) {
        expect(bloc.state, isNot(isA<FlowFailed<RelaxData>>()));
      },
    );

    blocTest<FlowBloc<RelaxData>, FlowState<RelaxData>>(
      'a zero-length range still fails validation on the step that produced it',
      build: build,
      act: (bloc) async {
        bloc.start();
        await Future<void>.delayed(Duration.zero);
        bloc.add(const StepCompleted('Reading'));
        await Future<void>.delayed(Duration.zero);
        bloc.add(const StepCompleted(TimeRange(from: from, to: from)));
      },
      skip: 2,
      verify: (bloc) {
        final s = bloc.state as FlowFailed<RelaxData>;
        expect(s.reason, 'Start and end time cannot be the same');
        // FlowBloc pins recovery to the current step for validation failures;
        // `recoveryFor` only applies to ErrorOccurred.
        expect(s.recoveryStep, const TimeRangeStep());
      },
    );
  });
}
