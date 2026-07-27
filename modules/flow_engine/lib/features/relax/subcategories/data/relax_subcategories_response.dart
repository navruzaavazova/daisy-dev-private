import 'package:flow_engine/features/relax/subcategories/domain/models/relax_subcategory.dart';

/// Response for `GET /api/v1/sub-categories/`.
///
/// Hand-parsed (flow_engine ships without codegen). Note the payload shape
/// differs from the groups endpoint: here `data` is the list itself, not a
/// `{results: [...]}` envelope.
class RelaxSubcategoriesResponse {
  const RelaxSubcategoriesResponse({required this.subcategories});

  factory RelaxSubcategoriesResponse.fromJson(Map<String, dynamic> json) {
    final raw = json['data'];
    final rows = raw is List ? raw.whereType<Map<String, dynamic>>().toList() : const <Map<String, dynamic>>[];

    final items = <RelaxSubcategory>[];
    for (var i = 0; i < rows.length; i++) {
      final row = rows[i];
      items.add(
        RelaxSubcategory(
          // TODO(navruza): drop the positional fallback once the endpoint
          // returns a real `id`. It currently doesn't — SubCategoriesDto in
          // `actions` parses only `category`/`name` and SubCategoriesMapper
          // fabricates `index + 1`, which is what the existing create UI ends
          // up sending. The index must be taken over the FULL list, before any
          // filtering, or the ids stop matching.
          id: (row['id'] as num?)?.toInt() ?? (i + 1),
          category: (row['category'] as num?)?.toInt() ?? 0,
          name: (row['name'] as String? ?? '').trim(),
        ),
      );
    }

    return RelaxSubcategoriesResponse(
      subcategories: items.where((s) => s.name.isNotEmpty).toList(),
    );
  }

  final List<RelaxSubcategory> subcategories;
}
