part of 'text_crud_bloc.dart';

@freezed
abstract class TextCrudState with _$TextCrudState {
  const factory TextCrudState({
    @Default(Statuses.initial) Statuses status,
    AiCrudModel? aiData,
    Failure? error,
  }) = _TextCrudState;
  const TextCrudState._();
}
