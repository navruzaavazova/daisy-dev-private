import 'dart:io';

import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'documents_event.dart';
part 'documents_state.dart';
part 'documents_bloc.freezed.dart';

class DocumentsBloc extends BaseBloc<DocumentsEvent, DocumentsState> {
  DocumentsBloc({
    required GetDocumentCurrentUseCase getDocumentCurrentUseCase,
    required SubmitDocumentUseCase submitDocumentUseCase,
  })  : _getDocumentCurrentUseCase = getDocumentCurrentUseCase,
        _submitDocumentUseCase = submitDocumentUseCase,
        super(DocumentsState()) {
    on<LoadDocumentEvent>(_loadDocument);
    on<SubmitDocumentEvent>(_submitDocument);
  }

  final GetDocumentCurrentUseCase _getDocumentCurrentUseCase;
  final SubmitDocumentUseCase _submitDocumentUseCase;

  Future<void> _loadDocument(
    LoadDocumentEvent event,
    Emitter<DocumentsState> emit,
  ) async {
    emit(
      event.isRefresh
          ? state.copyWith(isRefreshing: true)
          : state.copyWith(loadDocumentStatus: Statuses.loading),
    );

    final result = await _getDocumentCurrentUseCase(
      GetDocumentCurrentParams(
        slug: event.slug,
        language: event.language,
      ),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          errorMessage: f.message,
          loadDocumentStatus: Statuses.error,
          isRefreshing: false,
        ),
      ),
      onSuccess: (document) => emit(
        state.copyWith(
          document: document,
          loadDocumentStatus: Statuses.success,
          isRefreshing: false,
        ),
      ),
    );
  }

  Future<void> _submitDocument(
    SubmitDocumentEvent event,
    Emitter<DocumentsState> emit,
  ) async {
    final document = state.document;
    if (document == null) return;

    emit(state.copyWith(submitDocumentStatus: Statuses.loading));

    final result = await _submitDocumentUseCase(
      SubmitDocumentParams(
        email: event.email,
        consents: [
          ConsentParams(
            documentSlug: document.document,
            documentVersionId: document.id,
            accepted: true,
          ),
        ],
        source: Platform.isAndroid ? 'android' : 'ios',
        metadata: {
          'device_id': Platform.isAndroid ? 'android' : 'ios',
        },
        website: "support@aidaisy.ai",
      ),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          errorMessage: f.message,
          submitDocumentStatus: Statuses.error,
        ),
      ),
      onSuccess: (_) => emit(
        state.copyWith(submitDocumentStatus: Statuses.success),
      ),
    );
  }
}
