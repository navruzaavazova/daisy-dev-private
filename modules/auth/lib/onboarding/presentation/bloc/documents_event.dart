part of 'documents_bloc.dart';

@immutable
sealed class DocumentsEvent {
  const DocumentsEvent();
}

class LoadDocumentEvent extends DocumentsEvent {
  const LoadDocumentEvent();
}

class SubmitDocumentEvent extends DocumentsEvent {
  const SubmitDocumentEvent({required this.email});

  final String email;
}
