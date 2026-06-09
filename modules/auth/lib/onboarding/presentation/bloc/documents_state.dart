part of 'documents_bloc.dart';

@freezed
abstract class DocumentsState with _$DocumentsState {
  const factory DocumentsState({
    DocumentModel? document,
    @Default(Statuses.initial) Statuses loadDocumentStatus,
    @Default(Statuses.initial) Statuses submitDocumentStatus,
    Failure? error,
    String? errorMessage,
  }) = _DocumentsState;
  const DocumentsState._();
}
