import 'package:actions/actions.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main/home_summary/data/category_resolver.dart';
import 'package:main/home_summary/domain/category_mapping.dart';
import 'package:main/home_summary/domain/models/snapshot_item.dart';

class _FakeCategoriesRepository implements CategoriesRepository {
  _FakeCategoriesRepository(this.categories, {this.fails = false});

  final List<Category> categories;
  final bool fails;
  int calls = 0;

  @override
  Future<List<Category>> getCategories() async {
    calls++;
    if (fails) throw Exception('offline');
    return categories;
  }

  @override
  Future<List<SubCategory>> getSubCategories() async => const [];
}

CategoryResolver _resolver(_FakeCategoriesRepository repository) =>
    CategoryResolver(
      getCategories: GetCategoriesUseCase(repository: repository),
    );

/// The **real** table, captured from `GET /api/v1/categories/` on production
/// (backend.aidaisy.ai) on 2026-07-10. Kept verbatim so nobody has to guess
/// again — and so a backend taxonomy change breaks a test, not the home screen.
///
/// Note 3 = Relax and 4 = Finance. The old client heuristic guessed 3 = family
/// and 4 = leisure. Both were wrong.
final _table = [
  const Category(id: 1, name: 'Work', slug: 'work'),
  const Category(id: 2, name: 'Health', slug: 'health'),
  const Category(id: 3, name: 'Relax', slug: 'relax'),
  const Category(id: 4, name: 'Finance', slug: 'finance'),
  const Category(id: 5, name: 'Relationship', slug: 'relationship'),
  const Category(id: 6, name: 'Work & Study', slug: 'work-study'),
  const Category(
    id: 7,
    name: 'Family & Relationships',
    slug: 'family-relationships',
  ),
];

/// An id no live category claims.
const _unknownId = 99;

void main() {
  group('the real production taxonomy', () {
    test('the table gets the ids the heuristic never could', () async {
      final resolver = _resolver(_FakeCategoriesRepository(_table));
      await resolver.ensureLoaded();

      expect(resolver.isLoaded, isTrue);
      expect(resolver.resolve(code: 1), SnapCategory.work);
      expect(resolver.resolve(code: 2), SnapCategory.health);

      // The heuristic answers "work" for all of these; the table knows better.
      expect(resolver.resolve(code: 5), SnapCategory.family);
      expect(resolver.resolve(code: 6), SnapCategory.work);
      expect(resolver.resolve(code: 7), SnapCategory.family);
      expect(categoryFrom(code: 5), SnapCategory.work);
      expect(categoryFrom(code: 7), SnapCategory.work);
    });
  });

  group('a family meet-up must never be swallowed by the relax gate', () {
    test('code 3 stays family, even though /categories/ calls it Relax',
        () async {
      final resolver = _resolver(_FakeCategoriesRepository(_table));
      await resolver.ensureLoaded();

      // Only the family module writes category 3 (_familyCategory = 3). If the
      // table won here, every meet-up would resolve to leisure — which is gated
      // off — and family would vanish from the summary.
      expect(resolver.resolve(code: 3), SnapCategory.family);
      expect(SnapCategory.family.isSummarised, isTrue);
    });

    test('code 4 stays leisure, and leisure stays gated off', () async {
      final resolver = _resolver(_FakeCategoriesRepository(_table));
      await resolver.ensureLoaded();

      // Only the leisure module writes category 4, and leisure is not shipped.
      expect(resolver.resolve(code: 4), SnapCategory.leisure);
      expect(SnapCategory.leisure.isSummarised, isFalse);
    });

    test('an explicit backend label still overrides the convention', () async {
      final resolver = _resolver(_FakeCategoriesRepository(_table));
      await resolver.ensureLoaded();

      // If the server ever labels a category-3 record "Relax", believe it.
      expect(resolver.resolve(code: 3, display: 'Relax'), SnapCategory.leisure);
      expect(
        resolver.resolve(code: 3, display: 'Family & Relationships'),
        SnapCategory.family,
      );
    });
  });

  group('a record\'s own display name outranks everything', () {
    test('because the id namespace is not proven shared across endpoints',
        () async {
      final resolver = _resolver(_FakeCategoriesRepository(_table));
      await resolver.ensureLoaded();

      expect(resolver.resolve(code: 1, display: 'Health'), SnapCategory.health);
      expect(
          resolver.resolve(code: 6, display: 'Finance'), SnapCategory.finance);
    });

    test('the table is used when a record carries no display name', () async {
      final resolver = _resolver(_FakeCategoriesRepository(_table));
      await resolver.ensureLoaded();

      // Production returns `"category_display": null` on many records.
      expect(resolver.resolve(code: 7), SnapCategory.family);
    });
  });

  group('it fetches once', () {
    test('concurrent adapters share a single request', () async {
      final repository = _FakeCategoriesRepository(_table);
      final resolver = _resolver(repository);

      await Future.wait([
        resolver.ensureLoaded(),
        resolver.ensureLoaded(),
        resolver.ensureLoaded(),
      ]);

      expect(repository.calls, 1);
    });

    test('later projections reuse the cached table', () async {
      final repository = _FakeCategoriesRepository(_table);
      final resolver = _resolver(repository);

      await resolver.ensureLoaded();
      await resolver.ensureLoaded();

      expect(repository.calls, 1);
    });
  });

  group('a lookup can never break the summary', () {
    test('a failed fetch degrades to the heuristic', () async {
      final resolver = _resolver(_FakeCategoriesRepository([], fails: true));

      await resolver.ensureLoaded();

      expect(resolver.isLoaded, isFalse);
      expect(resolver.resolve(display: 'Finance'), SnapCategory.finance);
      // Exactly what categoryFrom would have said, wrong guess and all.
      expect(resolver.resolve(code: 3), categoryFrom(code: 3));
    });

    test('a failed fetch is retried on the next projection', () async {
      final repository = _FakeCategoriesRepository([], fails: true);
      final resolver = _resolver(repository);

      await resolver.ensureLoaded();
      await resolver.ensureLoaded();

      // Not memoised into a permanent failure.
      expect(repository.calls, 2);
    });

    test('an unknown id falls through to the heuristic', () async {
      final resolver = _resolver(_FakeCategoriesRepository(_table));
      await resolver.ensureLoaded();

      expect(resolver.resolve(code: _unknownId), SnapCategory.work);
    });

    test('an all-unrecognisable table keeps guessing rather than locking in',
        () async {
      final repository = _FakeCategoriesRepository(const [
        Category(id: 1, name: 'Zzz', slug: 'zzz'),
      ]);
      final resolver = _resolver(repository);

      await resolver.ensureLoaded();

      expect(resolver.isLoaded, isFalse);
    });
  });

  group('categoryFromName says "I do not know"', () {
    test('rather than defaulting to work', () {
      expect(categoryFromName('something-new'), isNull);
      expect(categoryFromName(''), isNull);
      expect(categoryFromName(null), isNull);
    });

    test('it understands every live slug', () {
      expect(categoryFromName('work'), SnapCategory.work);
      expect(categoryFromName('health'), SnapCategory.health);
      expect(categoryFromName('relax'), SnapCategory.leisure);
      expect(categoryFromName('finance'), SnapCategory.finance);
      expect(categoryFromName('relationship'), SnapCategory.family);
      expect(categoryFromName('work-study'), SnapCategory.work);
      expect(categoryFromName('family-relationships'), SnapCategory.family);
    });
  });
}
