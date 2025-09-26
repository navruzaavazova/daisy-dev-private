part of 'voice_crud_bloc.dart';

@freezed
abstract class VoiceCrudState with _$VoiceCrudState {
  const factory VoiceCrudState({
    @Default(Statuses.initial) Statuses status,
    VoiceCrudModel? voiceData,
    Failure? error,
  }) = _VoiceCrudState;
  const VoiceCrudState._();
}