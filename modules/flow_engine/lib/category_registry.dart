import 'package:flow_engine/category_id.dart';
import 'package:flow_engine/flow_data.dart';
import 'package:flow_engine/flow_definition.dart';
import 'package:flutter/widgets.dart';

typedef ConfirmSheetBuilder<D extends FlowData> = Widget Function(
  BuildContext context,
  D data,
  VoidCallback onConfirm,
  VoidCallback onEdit,
);

typedef _ErasedConfirmSheetBuilder = Widget Function(
  BuildContext context,
  FlowData data,
  VoidCallback onConfirm,
  VoidCallback onEdit,
);

class CategoryRegistration<D extends FlowData> {
  const CategoryRegistration({
    required this.definition,
    required this.confirmSheetBuilder,
  });

  final FlowDefinition<D> definition;
  final ConfirmSheetBuilder<D> confirmSheetBuilder;
}

class CategoryRegistry {
  CategoryRegistry._();

  // Stored builders accept FlowData; the typed builder is wrapped on register.
  // Casting CategoryRegistration<MeetingData> → CategoryRegistration<FlowData>
  // would compile but blow up at call time, since function parameter types
  // are contravariant.
  static final Map<CategoryId, _ErasedConfirmSheetBuilder> _map = {};

  static void register<D extends FlowData>(
    CategoryRegistration<D> registration,
  ) {
    _map[registration.definition.categoryId] = (ctx, data, onConfirm, onEdit) =>
        registration.confirmSheetBuilder(
          ctx,
          data as D,
          onConfirm,
          onEdit,
        );
  }

  static Widget buildConfirmSheet(
    BuildContext context,
    CategoryId categoryId,
    FlowData data,
    VoidCallback onConfirm,
    VoidCallback onEdit,
  ) {
    final builder = _map[categoryId];
    assert(
      builder != null,
      '[CategoryRegistry] No category registered for "${categoryId.id}". '
      'Call CategoryRegistry.register(...) in main().',
    );
    return builder!(context, data, onConfirm, onEdit);
  }

  @visibleForTesting
  static void clear() => _map.clear();
}
