import 'package:common_base/common_base.dart';

class ConsentParams extends Equatable {
  const ConsentParams({
    required this.documentSlug,
    required this.documentVersionId,
    required this.accepted,
  });

  final String documentSlug;
  final int documentVersionId;
  final bool accepted;

  @override
  List<Object?> get props => [documentSlug, documentVersionId, accepted];
}
