import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';

class SubmitDocumentParams extends Equatable {
  const SubmitDocumentParams({
    required this.email,
    required this.consents,
    this.source,
    this.metadata,
    this.website,
  });

  final String email;
  final List<ConsentParams> consents;
  final String? source;
  final Map<String, dynamic>? metadata;
  final String? website;

  @override
  List<Object?> get props => [email, consents, source, metadata, website];
}
