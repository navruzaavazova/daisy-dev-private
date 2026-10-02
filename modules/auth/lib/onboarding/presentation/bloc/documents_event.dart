part of 'documents_bloc.dart';

@immutable
sealed class DocumentsEvent {
  const DocumentsEvent();
}

class LoadDocumentEvent extends DocumentsEvent {
  const LoadDocumentEvent({
    required this.slug,
    required this.language,
    this.isRefresh = false,
  });

  final String slug;
  final String language;

  /// Pull-to-refresh: вместо центрального лоадера крутится индикатор свайпа,
  /// текущее содержимое экрана остаётся под ним.
  final bool isRefresh;
}

class SubmitDocumentEvent extends DocumentsEvent {
  const SubmitDocumentEvent({required this.email});

  final String email;
}
