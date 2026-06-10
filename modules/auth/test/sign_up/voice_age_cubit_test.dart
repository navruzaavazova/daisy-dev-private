import 'package:auth/sign_up/data/services/services.dart';
import 'package:auth/sign_up/presentation/bloc/voice_age_cubit.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRecorder extends Mock implements AgeAudioRecorder {}

class _MockVoiceService extends Mock implements AgeVoiceService {}

void main() {
  late _MockRecorder recorder;
  late _MockVoiceService voice;

  setUp(() {
    recorder = _MockRecorder();
    voice = _MockVoiceService();
    when(() => recorder.stopRecording()).thenAnswer((_) async {});
    when(() => recorder.dispose()).thenAnswer((_) async {});
  });

  VoiceAgeCubit buildCubit() =>
      VoiceAgeCubit(recorder: recorder, voice: voice);

  group('VoiceAgeCubit', () {
    blocTest<VoiceAgeCubit, VoiceAgeState>(
      'tap goes idle -> recording',
      setUp: () => when(() => recorder.startRecording())
          .thenAnswer((_) async => '/tmp/age.m4a'),
      build: buildCubit,
      act: (cubit) => cubit.tapMic(),
      expect: () => [isA<VoiceAgeRecording>()],
    );

    blocTest<VoiceAgeCubit, VoiceAgeState>(
      'permission denied -> error',
      setUp: () =>
          when(() => recorder.startRecording()).thenAnswer((_) async => null),
      build: buildCubit,
      act: (cubit) => cubit.tapMic(),
      expect: () => [
        isA<VoiceAgeErrorState>().having(
          (s) => s.failure,
          'failure',
          VoiceAgeFailure.permissionDenied,
        ),
      ],
    );

    blocTest<VoiceAgeCubit, VoiceAgeState>(
      'full happy path: recording -> processing -> idle, emits age',
      setUp: () {
        when(() => recorder.startRecording())
            .thenAnswer((_) async => '/tmp/age.m4a');
        when(() => voice.transcribe(any()))
            .thenAnswer((_) async => 'fifty two');
        when(() => voice.extractAge(any())).thenAnswer((_) async => 52);
      },
      build: buildCubit,
      act: (cubit) async {
        final ages = <int>[];
        cubit.ages.listen(ages.add);
        await cubit.tapMic(); // start
        await cubit.tapMic(); // stop + process
        await Future<void>.delayed(Duration.zero); // let broadcast deliver
        expect(ages, [52]);
      },
      expect: () => [
        isA<VoiceAgeRecording>(),
        isA<VoiceAgeProcessing>(),
        isA<VoiceAgeIdle>(),
      ],
    );

    blocTest<VoiceAgeCubit, VoiceAgeState>(
      'no age in transcript -> notRecognized error',
      setUp: () {
        when(() => recorder.startRecording())
            .thenAnswer((_) async => '/tmp/age.m4a');
        when(() => voice.transcribe(any()))
            .thenAnswer((_) async => 'hello there');
        when(() => voice.extractAge(any())).thenAnswer((_) async => null);
      },
      build: buildCubit,
      act: (cubit) async {
        await cubit.tapMic();
        await cubit.tapMic();
      },
      expect: () => [
        isA<VoiceAgeRecording>(),
        isA<VoiceAgeProcessing>(),
        isA<VoiceAgeErrorState>().having(
          (s) => s.failure,
          'failure',
          VoiceAgeFailure.notRecognized,
        ),
      ],
    );

    blocTest<VoiceAgeCubit, VoiceAgeState>(
      'transcription throws -> transcriptionFailed error',
      setUp: () {
        when(() => recorder.startRecording())
            .thenAnswer((_) async => '/tmp/age.m4a');
        when(() => voice.transcribe(any()))
            .thenThrow(Exception('network down'));
      },
      build: buildCubit,
      act: (cubit) async {
        await cubit.tapMic();
        await cubit.tapMic();
      },
      expect: () => [
        isA<VoiceAgeRecording>(),
        isA<VoiceAgeProcessing>(),
        isA<VoiceAgeErrorState>().having(
          (s) => s.failure,
          'failure',
          VoiceAgeFailure.transcriptionFailed,
        ),
      ],
    );
  });
}
