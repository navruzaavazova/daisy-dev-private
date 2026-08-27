import 'package:flutter_test/flutter_test.dart';
import 'package:main/home_summary/domain/adapter/category_snapshot_adapter.dart';
import 'package:main/home_summary/domain/category_mapping.dart';
import 'package:main/home_summary/domain/models/snapshot_item.dart';
import 'package:main/home_summary/domain/models/summary_snapshot.dart';
import 'package:main/home_summary/domain/projector/snapshot_projector.dart';

final _now = DateTime(2026, 7, 10, 12);

SnapshotItem _item(SnapCategory category, {SnapItemKind? kind}) => SnapshotItem(
      category: category,
      kind: kind ?? SnapItemKind.event,
      recordId: category.index + 1,
      title: '${category.name} thing',
      nav: NavTargetKind.eventDetail,
      urgency: SnapUrgency.upcoming,
      end: _now.add(const Duration(days: 2)),
    );

class _FixedAdapter implements CategorySnapshotAdapter {
  const _FixedAdapter(this.items);
  final List<SnapshotItem> items;

  @override
  Future<List<SnapshotItem>> collect(SnapshotWindow window) async => items;
}

SummarySnapshot _snapshot(List<SnapshotItem> items) => SummarySnapshot(
      generatedAt: _now,
      windowStart: _now,
      windowEnd: _now,
      items: items,
      contentHash: contentHashOf(items),
    );

void main() {
  group('which categories ship', () {
    test('work, family and health are summarised', () {
      expect(SnapCategory.work.isSummarised, isTrue);
      expect(SnapCategory.family.isSummarised, isTrue);
      expect(SnapCategory.health.isSummarised, isTrue);
    });

    test('finance and leisure are held back while still in development', () {
      expect(SnapCategory.finance.isSummarised, isFalse);
      expect(SnapCategory.leisure.isSummarised, isFalse);
    });

    test('the summarised set is the single source of truth', () {
      expect(
        SnapCategory.summarised.toSet(),
        {SnapCategory.work, SnapCategory.family, SnapCategory.health},
      );
    });
  });

  group('the projector is the one gate', () {
    test('drops unreleased categories, keeps the rest', () async {
      final projector = SnapshotProjector(
        adapters: [
          _FixedAdapter([
            _item(SnapCategory.work),
            _item(SnapCategory.finance),
            _item(SnapCategory.family),
            _item(SnapCategory.leisure),
            _item(SnapCategory.health, kind: SnapItemKind.metric),
          ]),
        ],
      );

      final snapshot = await projector.project(_now);
      final categories = snapshot.items.map((i) => i.category).toSet();

      expect(categories, {
        SnapCategory.work,
        SnapCategory.family,
        SnapCategory.health,
      });
      expect(categories, isNot(contains(SnapCategory.finance)));
      expect(categories, isNot(contains(SnapCategory.leisure)));
    });

    test('an unreleased category cannot influence the content hash', () async {
      // If leisure leaked into the hash, a leisure edit would trigger a paid
      // regeneration for a category the user cannot even see.
      final withoutLeisure = SnapshotProjector(
        adapters: [
          _FixedAdapter([_item(SnapCategory.work)])
        ],
      );
      final withLeisure = SnapshotProjector(
        adapters: [
          _FixedAdapter(
              [_item(SnapCategory.work), _item(SnapCategory.leisure)]),
        ],
      );

      final a = await withoutLeisure.project(_now);
      final b = await withLeisure.project(_now);

      expect(a.contentHash, b.contentHash);
    });
  });

  group('a stale cache cannot render a disabled category', () {
    test('highlights and metrics re-apply the gate', () {
      // Simulates a snapshot persisted by an older build, before leisure was
      // switched off. `items` still holds it; the render paths must not.
      final stale = _snapshot([
        _item(SnapCategory.work),
        _item(SnapCategory.leisure),
        _item(SnapCategory.finance, kind: SnapItemKind.metric),
        _item(SnapCategory.health, kind: SnapItemKind.metric),
      ]);

      expect(stale.items, hasLength(4));
      expect(stale.highlights.map((i) => i.category), [SnapCategory.work]);
      expect(stale.metrics.map((i) => i.category), [SnapCategory.health]);
    });
  });

  group('classification stays honest even while gated', () {
    test('categoryFrom still labels finance and leisure correctly', () {
      // Gating is a product decision; mapping is a fact. Keeping them separate
      // is what makes enabling a category a one-word change.
      expect(categoryFrom(display: 'Finance'), SnapCategory.finance);
      expect(categoryFrom(code: 4), SnapCategory.leisure);
    });
  });
}
