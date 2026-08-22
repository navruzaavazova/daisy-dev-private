import 'package:ai_assistant/ai_assistant.dart';
import 'package:flow_engine/flow_engine.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:network/network.dart';

class _FakeAudioRecordService implements AudioRecordService {
  @override
  Future<String?> startRecording() async => '/tmp/voice.m4a';

  @override
  Future<void> stopRecording() async {}

  @override
  Stream<double> amplitudeStream({
    Duration interval = const Duration(milliseconds: 80),
  }) =>
      const Stream<double>.empty();
}

class _ThrowingWhisperService implements WhisperService {
  const _ThrowingWhisperService(this.error);

  final Object error;

  @override
  Future<String> transcribe(String audioPath) async => throw error;
}

void main() {
  ListeningCubit buildCubit(Object transcribeError) => ListeningCubit(
        audio: _FakeAudioRecordService(),
        whisper: _ThrowingWhisperService(transcribeError),
      );

  group('ListeningCubit when transcription is refused', () {
    test('429 surfaces as a limit, not as "didn\'t catch that"', () async {
      const failure = RateLimitFailure(message: 'quota');
      final cubit = buildCubit(failure);
      final seen = <ListeningState>[];
      final sub = cubit.stream.listen(seen.add);

      await cubit.pressDown();
      await cubit.pressUp();
      // Cubit отдаёт состояния в поток асинхронно — без этого отписка успевает
      // раньше доставки.
      await Future<void>.delayed(Duration.zero);
      await sub.cancel();
      await cubit.close();

      expect(seen.whereType<ListeningLimitReached>().single.failure, failure);
      // Иначе юзер повторил бы запись и упёрся в тот же отказ.
      expect(seen.whereType<ListeningError>(), isEmpty);
      expect(cubit.state, isA<ListeningIdle>());
    });

    test('any other failure still reads as a voice hiccup', () async {
      final cubit = buildCubit(const NoConnectionFailure());
      final seen = <ListeningState>[];
      final sub = cubit.stream.listen(seen.add);

      await cubit.pressDown();
      await cubit.pressUp();
      await Future<void>.delayed(Duration.zero);
      await sub.cancel();
      await cubit.close();

      expect(seen.whereType<ListeningError>().single.message, unheardMessage);
      expect(seen.whereType<ListeningLimitReached>(), isEmpty);
    });
  });
}
