import 'package:account/account.dart';

class HelpSupportRepositoryImpl implements HelpSupportRepository {
  HelpSupportRepositoryImpl({
    required HelpSupportRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  final HelpSupportRemoteDataSource _remoteDataSource;

  @override
  Future<List<FaqItemModel>> getFaq() async {
    final data = await _remoteDataSource.getFaq();

    if (data == null) throw Exception('No faq data found');

    return data.map((dto) => dto.toEntity()).toList();
  }

  @override
  Future<void> sendSupportRequest(SendSupportRequestParams params) {
    return _remoteDataSource.sendSupportRequest(
      SupportRequestDto(
        topic: params.topic.slug,
        email: params.email,
        message: params.message,
      ),
    );
  }
}
