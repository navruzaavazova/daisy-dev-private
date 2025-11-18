import 'dart:io';

import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'voice_crud_event.dart';
part 'voice_crud_state.dart';
part 'voice_crud_bloc.freezed.dart';

class VoiceCrudBloc extends BaseBloc<VoiceCrudEvent, VoiceCrudState> {
  VoiceCrudBloc({
    required VoiceCrudUseCase voiceCrudUseCase,
  })  : _voiceCrudUseCase = voiceCrudUseCase,
        super(VoiceCrudState()) {
    on<SetVoiceCrudEvent>(_sendVoice);
    on<VoiceResetRecord>(_onReset);
  }

  final VoiceCrudUseCase _voiceCrudUseCase;

  Future<void> _sendVoice(
      SetVoiceCrudEvent event, Emitter<VoiceCrudState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );
    final result = await _voiceCrudUseCase(
      AudioPathUseCaseParams(
        path: event.file.path,
      ),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          status: Statuses.error,
        ),
      ),
      onSuccess: (s) => emit(
        state.copyWith(
          text: s,
          status: Statuses.success,
        ),
      ),
    );
  }

  void _onReset(
    VoiceResetRecord event,
    Emitter<VoiceCrudState> emit,
  ) {
    emit(VoiceCrudState());
  }
}
