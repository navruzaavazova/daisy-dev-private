part of 'voice_crud_bloc.dart';

@immutable
abstract class VoiceCrudEvent {
  const VoiceCrudEvent();
}

class SetVoiceCrudEvent extends VoiceCrudEvent {
  const SetVoiceCrudEvent({
    required this.file,
  });
  final File file;
}

class VoiceResetRecord extends VoiceCrudEvent {
  const VoiceResetRecord();
}
