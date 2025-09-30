import 'dart:async';
import 'dart:io';

import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:math';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

part 'voice_record_event.dart';
part 'voice_record_state.dart';
part 'voice_record_bloc.freezed.dart';

class VoiceRecordBloc extends BaseBloc<VoiceRecordEvent, VoiceRecordState> {
  VoiceRecordBloc({
    this.debugFakeWave = false,
  }) : super(VoiceRecordState()) {
    on<StartRecord>(_onStart);
    on<StopRecord>(_onStop);
    on<TickRecord>(_onTick);
    on<AmpRecord>(_onAmp);
    on<ResetRecord>(_onReset);
  }

  final _rec = AudioRecorder();
  final bool debugFakeWave;

  Timer? _timer;
  Timer? _fakeTimer;
  StreamSubscription<Amplitude>? _ampSub;
  late DateTime _startAt;

  Future<String> _tmpFilePath() async {
    final dir = await getTemporaryDirectory();
    if (Platform.isIOS) {
      return '${dir.path}/voice_${DateTime.now().millisecondsSinceEpoch}.m4a';
    }
    return '${dir.path}/voice_${DateTime.now().millisecondsSinceEpoch}.mp3';
  }

  double _dbfsToLinear(double db) {
    if (db <= -160) return 0.0; // тишина
    final linear = pow(10, db / 20.0).toDouble();
    return linear.clamp(0.0, 1.0);
  }

  Future<void> _onStart(
    StartRecord event,
    Emitter<VoiceRecordState> emit,
  ) async {
    // сносим предыдущее
    _timer?.cancel();
    _fakeTimer?.cancel();
    await _ampSub?.cancel();

    emit(state.copyWith(
      status: VoiceStatus.recording,
      waveData: [],
      duration: Duration.zero,
      filePath: null,
    ));

    _startAt = DateTime.now();

    if (debugFakeWave) {
      double t = 0;
      _fakeTimer = Timer.periodic(const Duration(milliseconds: 80), (_) {
        t += 0.08;
        final amp = (sin(2 * pi * 2 * t) * 0.5 + 0.5) * 0.85; // 2 Гц, 0..0.85
        final now = DateTime.now().difference(_startAt);
        add(AmpRecord(duration: now, amplitude: amp));
      });
      _timer = Timer.periodic(const Duration(milliseconds: 100), (_) {
        final now = DateTime.now().difference(_startAt);
        if (now >= const Duration(minutes: 1)) {
          add(const StopRecord());
        } else {
          add(TickRecord(now));
        }
      });
      return;
    }

    // реальная запись
    final hasPermission = await _rec.hasPermission();
    if (!hasPermission) {
      emit(state.copyWith(status: VoiceStatus.idle));
      return;
    }

    final filePath = await _tmpFilePath();
    await _rec.start(
      const RecordConfig(encoder: AudioEncoder.aacLc),
      path: filePath,
    );

    emit(state.copyWith(filePath: filePath));

    // стрим амплитуды: dBFS -> линейка -> лёгкое EMA-сглаживание
    double last = 0;
    const alpha = 0.35;
    _ampSub = _rec.onAmplitudeChanged(const Duration(milliseconds: 80)).listen(
      (a) {
        final lin = _dbfsToLinear(a.current);
        final smooth = alpha * lin + (1 - alpha) * last;
        last = smooth;
        final now = DateTime.now().difference(_startAt);
        add(AmpRecord(duration: now, amplitude: smooth));
      },
    );

    // таймер длительности + автостоп
    _timer = Timer.periodic(const Duration(milliseconds: 100), (_) {
      final now = DateTime.now().difference(_startAt);
      if (now >= const Duration(minutes: 1)) {
        add(const StopRecord());
      } else {
        add(TickRecord(now));
      }
    });
  }

  void _onAmp(
    AmpRecord event,
    Emitter<VoiceRecordState> emit,
  ) {
    const cap = 2000; // ограничиваем размер, чтобы не лагало
    final next = List<double>.of(state.waveData ?? const [])
      ..add(event.amplitude);
    final trimmed = next.length > cap ? next.sublist(next.length - cap) : next;

    emit(state.copyWith(
      status: VoiceStatus.recording,
      duration: event.duration,
      waveData: trimmed,
    ));
  }

  void _onTick(
    TickRecord event,
    Emitter<VoiceRecordState> emit,
  ) {
    emit(state.copyWith(
      status: VoiceStatus.recording,
      duration: event.duration,
    ));
  }

  Future<void> _onStop(
    StopRecord event,
    Emitter<VoiceRecordState> emit,
  ) async {
    _timer?.cancel();
    _fakeTimer?.cancel();
    await _ampSub?.cancel();
    try {
      await _rec.stop();
    } catch (_) {
      // плагин иногда бросает, если уже остановлен — не трагедия
    }

    // твой fold для бизнес-логики
    emit(state.copyWith(status: VoiceStatus.finished));
  }

  void _onReset(
    ResetRecord event,
    Emitter<VoiceRecordState> emit,
  ) {
    _timer?.cancel();
    _fakeTimer?.cancel();
    _ampSub?.cancel();

    emit(state.copyWith(
      status: VoiceStatus.idle,
      duration: Duration.zero,
      waveData: [],
      filePath: null,
    ));
  }

  @override
  Future<void> close() async {
    _timer?.cancel();
    _fakeTimer?.cancel();
    await _ampSub?.cancel();
    try {
      await _rec.dispose();
    } catch (_) {}
    return super.close();
  }
}
