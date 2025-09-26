part of 'voice_record_bloc.dart';

@immutable
abstract class VoiceRecordEvent {
  const VoiceRecordEvent();
}

class StartRecord extends VoiceRecordEvent {
  const StartRecord();
}

class StopRecord extends VoiceRecordEvent {
  const StopRecord();
}

class TickRecord extends VoiceRecordEvent {
  const TickRecord(
    this.duration,
  );
  final Duration duration;
}

class AmpRecord extends VoiceRecordEvent {
  const AmpRecord({
    required this.amplitude,
    required this.duration,
  });
  final Duration duration;
  final double amplitude;
}

class ResetRecord extends VoiceRecordEvent {
  const ResetRecord();
}
