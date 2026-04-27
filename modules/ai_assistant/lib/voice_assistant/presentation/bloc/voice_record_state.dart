part of 'voice_record_bloc.dart';

@freezed
abstract class VoiceRecordState with _$VoiceRecordState {
  const factory VoiceRecordState({
    @Default(VoiceStatus.idle) VoiceStatus status,
    Duration? duration,
    String? filePath,
    List<double>? waveData,
  }) = _VoiceRecordState;
  const VoiceRecordState._();
}
