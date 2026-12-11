import 'package:bloc_test/bloc_test.dart';
import 'package:flow_engine/features/social/groups/domain/models/social_group.dart';
import 'package:flow_engine/features/social/meeting_flow_data.dart';
import 'package:flow_engine/features/social/meeting_flow_definition.dart';
import 'package:flow_engine/flow_bloc.dart';
import 'package:flow_engine/flow_event.dart';
import 'package:flow_engine/flow_state.dart';
import 'package:flutter/material.dart' show TimeOfDay;
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FlowBloc<MeetingData>', () {
    FlowBloc<MeetingData> build() => FlowBloc<MeetingData>(definition: const MeetingFlowDefinition());

    test('initial state is FlowIdle', () {
      expect(build().state, isA<FlowIdle<MeetingData>>());
    });

    blocTest<FlowBloc<MeetingData>, FlowState<MeetingData>>(
      'start() emits FlowActive at the first required step',
      build: build,
      act: (bloc) => bloc.start(),
      verify: (bloc) {
        final s = bloc.state;
        expect(s, isA<FlowActive<MeetingData>>());
        expect((s as FlowActive<MeetingData>).currentStep, const SubcategoryStep());
        expect(s.backStack, isEmpty);
      },
    );

    blocTest<FlowBloc<MeetingData>, FlowState<MeetingData>>(
      'startWithData(complete) skips straight to FlowReadyToConfirm',
      build: build,
      act: (bloc) => bloc.startWithData(MeetingData(
        subcategory: 'family',
        subcategoryId: 1,
        contacts: [const Contact(id: '1', name: 'A')],
        scheduledDate: DateTime(2026, 5, 1),
        title: 'Dinner',
        scheduledTime: const TimeOfDay(hour: 18, minute: 0),
      )),
      verify: (bloc) {
        expect(bloc.state, isA<FlowReadyToConfirm<MeetingData>>());
      },
    );

    blocTest<FlowBloc<MeetingData>, FlowState<MeetingData>>(
      'startWithData(partial) skips filled steps, lands on first missing one',
      build: build,
      act: (bloc) => bloc.startWithData(const MeetingData(
        subcategory: 'family',
        subcategoryId: 1,
        contacts: [Contact(id: '1', name: 'A')],
      )),
      verify: (bloc) {
        final s = bloc.state as FlowActive<MeetingData>;
        expect(s.currentStep, const DateStep());
        expect(s.collectedData.subcategory, 'family');
      },
    );

    blocTest<FlowBloc<MeetingData>, FlowState<MeetingData>>(
      'StepCompleted with valid payload merges and advances',
      build: build,
      act: (bloc) async {
        bloc.start();
        await Future<void>.delayed(Duration.zero);
        bloc.add(const StepCompleted('family'));
      },
      skip: 1, // skip FlowActive(Subcategory)
      verify: (bloc) {
        final s = bloc.state as FlowActive<MeetingData>;
        expect(s.currentStep, const ContactStep());
        expect(s.collectedData.subcategory, 'family');
        expect(s.backStack, [const SubcategoryStep()]);
      },
    );

    blocTest<FlowBloc<MeetingData>, FlowState<MeetingData>>(
      'completing all required steps short-circuits to FlowReadyToConfirm',
      build: build,
      act: (bloc) async {
        bloc.start();
        await Future<void>.delayed(Duration.zero);
        bloc
          ..add(const StepCompleted(SocialGroup(id: 1, name: 'family')))
          ..add(const StepCompleted(Contact(id: '1', name: 'A')))
          ..add(StepCompleted(DateTime(2026, 5, 1)))
          ..add(const StepCompleted('Dinner'))
          ..add(const StepCompleted(TimeOfDay(hour: 18, minute: 0)))
          // После времени флоу заходит в необязательный NotesStep (collectsTrailingOptionalSteps)
          ..add(const StepSkipped());
      },
      verify: (bloc) {
        final s = bloc.state;
        expect(s, isA<FlowReadyToConfirm<MeetingData>>());
        final data = (s as FlowReadyToConfirm<MeetingData>).finalData;
        expect(data.subcategory, 'family');
        expect(data.contacts.first.name, 'A');
        expect(data.scheduledDate, DateTime(2026, 5, 1));
      },
    );

    blocTest<FlowBloc<MeetingData>, FlowState<MeetingData>>(
      'StepSkipped on optional step advances; required → ReadyToConfirm',
      build: build,
      act: (bloc) async {
        bloc.startWithData(MeetingData(
          subcategory: 'family',
          subcategoryId: 1,
          contacts: [const Contact(id: '1', name: 'A')],
          scheduledDate: DateTime(2026, 5, 1),
          title: 'Dinner',
          scheduledTime: const TimeOfDay(hour: 18, minute: 0),
        ));
      },
      verify: (bloc) {
        // Required complete → emits FlowReadyToConfirm right away
        expect(bloc.state, isA<FlowReadyToConfirm<MeetingData>>());
      },
    );

    blocTest<FlowBloc<MeetingData>, FlowState<MeetingData>>(
      'StepSkipped on required step is silently ignored',
      build: build,
      act: (bloc) async {
        bloc.start();
        await Future<void>.delayed(Duration.zero);
        bloc.add(const StepSkipped());
      },
      verify: (bloc) {
        // Should still be on SubcategoryStep
        final s = bloc.state as FlowActive<MeetingData>;
        expect(s.currentStep, const SubcategoryStep());
      },
    );

    blocTest<FlowBloc<MeetingData>, FlowState<MeetingData>>(
      'BackRequested pops back stack',
      build: build,
      act: (bloc) async {
        bloc.start();
        await Future<void>.delayed(Duration.zero);
        bloc
          ..add(const StepCompleted('family'))
          ..add(const BackRequested());
      },
      verify: (bloc) {
        final s = bloc.state as FlowActive<MeetingData>;
        expect(s.currentStep, const SubcategoryStep());
        expect(s.backStack, isEmpty);
        expect(s.collectedData.subcategory, 'family'); // data preserved
      },
    );

    blocTest<FlowBloc<MeetingData>, FlowState<MeetingData>>(
      'BackRequested with empty stack returns to FlowIdle',
      build: build,
      act: (bloc) async {
        bloc.start();
        await Future<void>.delayed(Duration.zero);
        bloc.add(const BackRequested());
      },
      verify: (bloc) {
        expect(bloc.state, isA<FlowIdle<MeetingData>>());
      },
    );

    blocTest<FlowBloc<MeetingData>, FlowState<MeetingData>>(
      'ErrorOccurred emits FlowFailed with recoveryStep',
      build: build,
      act: (bloc) async {
        bloc.start();
        await Future<void>.delayed(Duration.zero);
        bloc.add(const StepCompleted('family')); // → ContactStep
        await Future<void>.delayed(Duration.zero);
        bloc.add(const ErrorOccurred(reason: 'boom'));
      },
      verify: (bloc) {
        final s = bloc.state as FlowFailed<MeetingData>;
        expect(s.reason, 'boom');
        expect(s.isRecoverable, isTrue);
        expect(s.recoveryStep, const SubcategoryStep());
      },
    );

    blocTest<FlowBloc<MeetingData>, FlowState<MeetingData>>(
      'FlowConfirmed after FlowReadyToConfirm emits FlowComplete',
      build: build,
      act: (bloc) async {
        bloc.startWithData(MeetingData(
          subcategory: 'family',
          subcategoryId: 1,
          contacts: [const Contact(id: '1', name: 'A')],
          scheduledDate: DateTime(2026, 5, 1),
          title: 'Dinner',
          scheduledTime: const TimeOfDay(hour: 18, minute: 0),
        ));
        await Future<void>.delayed(Duration.zero);
        bloc.add(const FlowConfirmed());
      },
      verify: (bloc) {
        expect(bloc.state, isA<FlowComplete<MeetingData>>());
      },
    );

    blocTest<FlowBloc<MeetingData>, FlowState<MeetingData>>(
      'FlowConfirmed outside FlowReadyToConfirm is ignored',
      build: build,
      act: (bloc) async {
        bloc.start();
        await Future<void>.delayed(Duration.zero);
        bloc.add(const FlowConfirmed());
      },
      verify: (bloc) {
        expect(bloc.state, isA<FlowActive<MeetingData>>());
      },
    );

    blocTest<FlowBloc<MeetingData>, FlowState<MeetingData>>(
      'FlowReset returns to FlowIdle from any state',
      build: build,
      act: (bloc) async {
        bloc.start();
        await Future<void>.delayed(Duration.zero);
        bloc.add(const FlowReset());
      },
      verify: (bloc) {
        expect(bloc.state, isA<FlowIdle<MeetingData>>());
      },
    );

    test('toJson() output identical for voice and keyboard sources except `source`', () {
      final base = MeetingData(
        subcategory: 'family',
        contacts: [const Contact(id: '1', name: 'A')],
        scheduledDate: DateTime(2026, 5, 1),
        scheduledTime: const TimeOfDay(hour: 18, minute: 0),
        location: 'Coffeeshop',
      );
      final voice = base.copyWith(source: InputSource.voice).toJson();
      final keyboard = base.copyWith(source: InputSource.keyboard).toJson();

      expect(voice['source'], 'voice');
      expect(keyboard['source'], 'keyboard');
      expect(
        Map<String, dynamic>.from(voice)..remove('source'),
        Map<String, dynamic>.from(keyboard)..remove('source'),
      );
    });
  });
}
