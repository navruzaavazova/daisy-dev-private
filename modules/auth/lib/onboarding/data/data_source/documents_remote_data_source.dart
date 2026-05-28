import 'package:auth/auth.dart';
import 'package:common_base/endpoints.dart';
import 'package:network/network.dart';

class DocumentsRemoteDataSource {
  const DocumentsRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<DocumentCurrentDto?> getDocumentCurrent(
    DocumentCurrentRequestDto request,
  ) async {
    final result = await _apiService.get<DocumentCurrentResponse>(
      Endpoints.documentCurrent(request.slug),
      params: {
        if (request.language != null) 'language': request.language,
      },
      parser: ObjectParser(
        DocumentCurrentResponse.fromJson,
      ),
    );
    return result.data;
  }

  Future<SubmitDocumentDto?> submitDocument(
    SubmitDocumentRequestDto request,
  ) async {
    final result = await _apiService.post<SubmitDocumentResponse>(
      Endpoints.submitDocument,
      body: request.toJson(),
      parser: ObjectParser(
        SubmitDocumentResponse.fromJson,
      ),
    );
    return result.data;
  }
}
