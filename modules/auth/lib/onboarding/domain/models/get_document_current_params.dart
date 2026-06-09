import 'package:common_base/common_base.dart';

class GetDocumentCurrentParams extends Equatable {
  const GetDocumentCurrentParams({
    required this.slug,
    this.language,
  });

  final String slug;
  final String? language;

  @override
  List<Object?> get props => [slug, language];
}
