import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'text_crud_event.dart';
part 'text_crud_state.dart';
part 'text_crud_bloc.freezed.dart';

class TextCrudBloc extends BaseBloc<TextCrudEvent, TextCrudState> {
  TextCrudBloc({
    required TextCrudUseCase textCrudUseCase,
  })  : _textCrudUseCase = textCrudUseCase,
        super(TextCrudState()) {
    on<SetTextCrudEvent>(_sendText);
  }
  final TextCrudUseCase _textCrudUseCase;

  Future<void> _sendText(
      SetTextCrudEvent event, Emitter<TextCrudState> emit) async {
    emit(
      state.copyWith(
        status: Statuses.loading,
      ),
    );
    final result = await _textCrudUseCase(
      TextCrudUseCaseParams(
        text: event.text,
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
          aiData: s,
          status: Statuses.success,
        ),
      ),
    );
  }
}
