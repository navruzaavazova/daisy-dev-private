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
  const reading = RelaxSubcategory(id: 2, category: 9, name: 'Reading');
  const from = TimeOfDay(hour: 9, minute: 0);
  const to = TimeOfDay(hour: 10, minute: 0);

  const submission = RelaxActivitySubmission(
    subcategory: reading,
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

    test('a label without a backend id does not complete the flow', () {
      const data = RelaxData(
        title: 'Reading a book',
        timeFrom: from,
        timeTo: to,
        subCategory: 'Reading',
      );
      expect(data.isComplete, isFalse);
      expect(data.copyWith(subCategoryId: 2).isComplete, isTrue);
    });

    test('a missing date does not block completion', () {
      const data = RelaxData(
        title: 'Reading a book',
        timeFrom: from,
        timeTo: to,
        subCategoryId: 2,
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
      'the time range advances to the subcategory summary, not a terminal',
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
        expect(s.currentStep, const RelaxSubcategoryStep());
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
        expect(data.subCategory, 'Reading');
        expect(data.subCategoryId, 2);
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
        bloc.add(const StepCompleted(RelaxActivitySubmission(
          subcategory: reading,
          title: 'Reading a book',
          timeFrom: TimeOfDay(hour: 18, minute: 0),
          timeTo: TimeOfDay(hour: 19, minute: 30),
        )));
      },
      skip: 1,
      verify: (bloc) {
        final data = (bloc.state as FlowComplete<RelaxData>).finalData;
        expect(data.title, 'Reading a book');
        expect(data.timeFrom, const TimeOfDay(hour: 18, minute: 0));
        expect(data.timeTo, const TimeOfDay(hour: 19, minute: 30));
      },
    );

    blocTest<FlowBloc<RelaxData>, FlowState<RelaxData>>(
      'a voice preseed lands straight on the subcategory summary',
      build: build,
      act: (bloc) => bloc.startWithData(RelaxData(
        title: 'Reading',
        date: DateTime(2026, 5, 1),
        timeFrom: from,
        timeTo: to,
      )),
      verify: (bloc) {
        final s = bloc.state as FlowActive<RelaxData>;
        expect(s.currentStep, const RelaxSubcategoryStep());
        expect(s.collectedData.title, 'Reading');
      },
    );

    blocTest<FlowBloc<RelaxData>, FlowState<RelaxData>>(
      'a spoken subcategory label alone does not complete the flow',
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
        // payload — validation is what stops a label with no backend id from
        // finalizing the flow.
        final s = bloc.state as FlowFailed<RelaxData>;
        expect(s.reason, 'Pick a category to continue');
        expect(s.recoveryStep, const RelaxSubcategoryStep());
        expect(s.partialData.subCategoryId, isNull);
      },
    );

    blocTest<FlowBloc<RelaxData>, FlowState<RelaxData>>(
      'an inverted range fails validation on the step that produced it',
      build: build,
      act: (bloc) async {
        bloc.start();
        await Future<void>.delayed(Duration.zero);
        bloc.add(const StepCompleted('Reading'));
        await Future<void>.delayed(Duration.zero);
        bloc.add(const StepCompleted(TimeRange(from: to, to: from)));
      },
      skip: 2,
      verify: (bloc) {
        final s = bloc.state as FlowFailed<RelaxData>;
        expect(s.reason, 'End time must be after start time');
        // FlowBloc pins recovery to the current step for validation failures;
        // `recoveryFor` only applies to ErrorOccurred.
        expect(s.recoveryStep, const TimeRangeStep());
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
        RelaxSubcategoriesResponse.fromJson(const {'data': 'nope'}).subcategories,
        isEmpty,
      );
    });
  });
}
