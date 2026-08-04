import 'package:account/account.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

class PrivacyDocumentRemoteDataSource {
  const PrivacyDocumentRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<PrivacyDocumentDto?> getDocumentCurrent(
    PrivacyDocumentRequestDto request,
  ) async {
    final result = await _apiService.get<PrivacyDocumentResponse>(
      Endpoints.documentCurrent(request.slug),
      params: {
        if (request.language != null) 'language': request.language,
      },
      parser: ObjectParser(
        PrivacyDocumentResponse.fromJson,
      ),
    );
    return result.data;
  }
}
