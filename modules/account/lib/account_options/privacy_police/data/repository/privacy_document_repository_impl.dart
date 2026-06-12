import 'package:account/account.dart';

class PrivacyDocumentRepositoryImpl implements PrivacyDocumentRepository {
  PrivacyDocumentRepositoryImpl({
    required PrivacyDocumentRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  final PrivacyDocumentRemoteDataSource _remoteDataSource;

  @override
  Future<PrivacyDocumentModel> getDocumentCurrent(
    GetPrivacyDocumentParams params,
  ) async {
    final data = await _remoteDataSource.getDocumentCurrent(
      PrivacyDocumentRequestDto(
        slug: params.slug,
        language: params.language,
      ),
    );

    if (data == null) throw Exception('No document data found');

    return data.toEntity();
  }
}
