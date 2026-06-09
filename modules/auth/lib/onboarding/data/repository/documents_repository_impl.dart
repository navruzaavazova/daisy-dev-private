import 'package:auth/auth.dart';

class DocumentsRepositoryImpl implements DocumentsRepository {
  DocumentsRepositoryImpl({
    required DocumentsRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  final DocumentsRemoteDataSource _remoteDataSource;

  @override
  Future<DocumentModel> getDocumentCurrent(
    GetDocumentCurrentParams params,
  ) async {
    final data = await _remoteDataSource.getDocumentCurrent(
      DocumentCurrentRequestDto(
        slug: params.slug,
        language: params.language,
      ),
    );

    if (data == null) throw Exception('No document data found');

    return data.toEntity();
  }

  @override
  Future<SubmitDocumentModel> submitDocument(SubmitDocumentParams params) async {
    final data = await _remoteDataSource.submitDocument(
      SubmitDocumentRequestDto(
        email: params.email,
        consents: params.consents
            .map(
              (c) => ConsentDto(
                documentSlug: c.documentSlug,
                documentVersionId: c.documentVersionId,
                accepted: c.accepted,
              ),
            )
            .toList(),
        source: params.source,
        metadata: params.metadata,
        website: params.website,
      ),
    );
    if (data == null) throw Exception('No document data found');

    return data.toEntity();
  }
}
