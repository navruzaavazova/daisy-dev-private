import 'package:common_base/common_base.dart';

class GetPrivacyDocumentParams extends Equatable {
  const GetPrivacyDocumentParams({
    required this.slug,
    this.language,
  });

  final String slug;
  final String? language;

  @override
  List<Object?> get props => [slug, language];
}
