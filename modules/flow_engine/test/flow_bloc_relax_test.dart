import 'package:bloc_test/bloc_test.dart';
import 'package:flow_engine/features/relax/relax_flow_data.dart';
import 'package:flow_engine/features/relax/relax_flow_definition.dart';
import 'package:flow_engine/features/relax/subcategories/subcategories.dart';
import 'package:flow_engine/flow_bloc.dart';
import 'package:flow_engine/flow_event.dart';
import 'package:flow_engine/flow_state.dart';
import 'package:flow_engine/time_range.dart';
import 'package:flutter/material.dart' show TimeOfDay;
import 'package:flutter_test/flutter_test.dart';

void main() {
  const from = TimeOfDay(hour: 9, minute: 0);
  const to = TimeOfDay(hour: 10, minute: 0);
  final day = DateTime(2026, 5, 1);

  group('RelaxData', () {
    test('missingRequiredStepIds only names steps the definition declares', () {
      final declared =
          const RelaxFlowDefinition().steps.map((s) => s.id).toSet();
      expect(const RelaxData().missingRequiredStepIds, isNotEmpty);
      expect(
        const RelaxData().missingRequiredStepIds.toSet().difference(declared),
        isEmpty,
      );
    });

    test('every required field has to be filled before the flow completes', () {
      final partial = RelaxData(habitName: 'Reading', date: day);
      expect(partial.isComplete, isFalse);
      expect(
        partial.copyWith(timeFrom: from, timeTo: to).isComplete,
        isTrue,
      );
    });

    test('notes stay optional', () {
      final data = RelaxData(
        habitName: 'Reading',
        date: day,
        timeFrom: from,
        timeTo: to,
      );
      expect(data.notes, isNull);
      expect(data.isComplete, isTrue);
    });
  });

  group('FlowBloc<RelaxData>', () {
    FlowBloc<RelaxData> build() =>
        FlowBloc<RelaxData>(definition: const RelaxFlowDefinition());

    test('initial state is FlowIdle', () {
      expect(build().state, isA<FlowIdle<RelaxData>>());
    });

    blocTest<FlowBloc<RelaxData>, FlowState<RelaxData>>(
      'start() emits FlowActive at the habit name step',
      build: build,
      act: (bloc) => bloc.start(),
      verify: (bloc) {
        final s = bloc.state;
        expect(s, isA<FlowActive<RelaxData>>());
        expect((s as FlowActive<RelaxData>).currentStep, const HabitNameStep());
        expect(s.backStack, isEmpty);
      },
    );

    blocTest<FlowBloc<RelaxData>, FlowState<RelaxData>>(
      'the habit name advances to the date step',
      build: build,
      act: (bloc) async {
        bloc.start();
        await Future<void>.delayed(Duration.zero);
        bloc.add(const StepCompleted('Reading'));
      },
      skip: 1,
      verify: (bloc) {
        final s = bloc.state as FlowActive<RelaxData>;
        expect(s.currentStep, const RelaxDateStep());
        expect(s.collectedData.habitName, 'Reading');
        expect(s.backStack, [const HabitNameStep()]);
      },
    );

    blocTest<FlowBloc<RelaxData>, FlowState<RelaxData>>(
      'the date advances to the time range step',
      build: build,
      act: (bloc) async {
        bloc.start();
        await Future<void>.delayed(Duration.zero);
        bloc.add(const StepCompleted('Reading'));
        await Future<void>.delayed(Duration.zero);
        bloc.add(StepCompleted(day));
      },
      skip: 2,
      verify: (bloc) {
        final s = bloc.state as FlowActive<RelaxData>;
        expect(s.currentStep, const TimeRangeStep());
        expect(s.collectedData.date, day);
      },
    );

    blocTest<FlowBloc<RelaxData>, FlowState<RelaxData>>(
      'the time range fills the last required field and asks to confirm',
      build: build,
      act: (bloc) async {
        bloc.start();
        await Future<void>.delayed(Duration.zero);
        bloc.add(const StepCompleted('Reading'));
        await Future<void>.delayed(Duration.zero);
        bloc.add(StepCompleted(day));
        await Future<void>.delayed(Duration.zero);
        bloc.add(const StepCompleted(TimeRange(from: from, to: to)));
      },
      skip: 3,
      verify: (bloc) {
        // The optional notes step is skipped: the flow doesn't opt into
        // collectsTrailingOptionalSteps, so isComplete terminates it.
        final s = bloc.state;
        expect(s, isA<FlowReadyToConfirm<RelaxData>>());
        final data = (s as FlowReadyToConfirm<RelaxData>).finalData;
        expect(data.timeFrom, from);
        expect(data.timeTo, to);
      },
    );

    blocTest<FlowBloc<RelaxData>, FlowState<RelaxData>>(
      'confirming completes the flow',
      build: build,
      act: (bloc) async {
        bloc.startWithData(RelaxData(
          habitName: 'Reading',
          date: day,
          timeFrom: from,
          timeTo: to,
        ));
        await Future<void>.delayed(Duration.zero);
        bloc.add(const FlowConfirmed());
      },
      skip: 1,
      verify: (bloc) {
        // No submitter is registered in tests, so FlowBloc completes locally.
        final s = bloc.state;
        expect(s, isA<FlowComplete<RelaxData>>());
        expect((s as FlowComplete<RelaxData>).finalData.habitName, 'Reading');
      },
    );

    blocTest<FlowBloc<RelaxData>, FlowState<RelaxData>>(
      'a voice preseed skips ahead to the first missing field',
      build: build,
      act: (bloc) => bloc.startWithData(RelaxData(
        habitName: 'Reading',
        date: day,
      )),
      verify: (bloc) {
        final s = bloc.state as FlowActive<RelaxData>;
        expect(s.currentStep, const TimeRangeStep());
        expect(s.collectedData.habitName, 'Reading');
      },
    );

    blocTest<FlowBloc<RelaxData>, FlowState<RelaxData>>(
      'an inverted range fails validation on the step that produced it',
      build: build,
      act: (bloc) async {
        bloc.startWithData(RelaxData(habitName: 'Reading', date: day));
        await Future<void>.delayed(Duration.zero);
        bloc.add(const StepCompleted(TimeRange(from: to, to: from)));
      },
      skip: 1,
      verify: (bloc) {
        final s = bloc.state as FlowFailed<RelaxData>;
        expect(s.reason, 'End time must be after start time');
        // FlowBloc pins recovery to the current step for validation failures;
        // `recoveryFor` only applies to ErrorOccurred.
        expect(s.recoveryStep, const TimeRangeStep());
        expect(s.partialData.timeFrom, isNull);
      },
    );
  });

  group('RelaxSubcategoriesResponse', () {
    test('falls back to 1-based positions when the payload carries no id', () {
      final parsed = RelaxSubcategoriesResponse.fromJson({
        'data': [
          {'category': 1, 'name': 'Meeting'},
          {'category': 9, 'name': 'Reading'},
          {'category': 9, 'name': 'Gaming'},
        ],
      });

      expect(parsed.subcategories.map((s) => s.id), [1, 2, 3]);
      expect(parsed.subcategories.map((s) => s.name), [
        'Meeting',
        'Reading',
        'Gaming',
      ]);
    });

    test('prefers a real id when the payload has one', () {
      final parsed = RelaxSubcategoriesResponse.fromJson({
        'data': [
          {'id': 42, 'category': 9, 'name': 'Travel'},
        ],
      });

      expect(parsed.subcategories.single.id, 42);
    });

    test('tolerates a missing or malformed data field', () {
      expect(
        RelaxSubcategoriesResponse.fromJson(const {}).subcategories,
        isEmpty,
      );
      expect(
        RelaxSubcategoriesResponse.fromJson(const {'data': 'nope'})
            .subcategories,
        isEmpty,
      );
    });
  });
}
