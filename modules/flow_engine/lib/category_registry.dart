import 'package:flow_engine/category_id.dart';
import 'package:flow_engine/flow_data.dart';
import 'package:flow_engine/flow_definition.dart';
import 'package:flow_engine/flow_step.dart';
import 'package:flow_engine/submission/flow_submitter.dart';
import 'package:flutter/widgets.dart';

/// Requests editing a single [step] from the confirm screen.
typedef OnEditStep = void Function(FlowStep step);

typedef ConfirmSheetBuilder<D extends FlowData> = Widget Function(
  BuildContext context,
  D data,
  OnEditStep onEditStep,
);

typedef SuccessSheetBuilder<D extends FlowData> = Widget Function(
  BuildContext context,
  D data,
);

typedef _ErasedConfirmSheetBuilder = Widget Function(
  BuildContext context,
  FlowData data,
  OnEditStep onEditStep,
);

typedef _ErasedSuccessSheetBuilder = Widget Function(
  BuildContext context,
  FlowData data,
);

class CategoryRegistration<D extends FlowData> {
  const CategoryRegistration({
    required this.definition,
    required this.confirmSheetBuilder,
    this.successSheetBuilder,
    this.submitterFactory,
  });

  final FlowDefinition<D> definition;
  final ConfirmSheetBuilder<D> confirmSheetBuilder;

  /// Optional sheet shown when the flow reaches [FlowComplete]. Categories
  /// that skip the confirm step (definition.requiresConfirmation == false)
  /// should register one here to keep success UI out of the host shell. Null
  /// = no sheet, the host just pops back to the launching page.
  final SuccessSheetBuilder<D>? successSheetBuilder;

  /// Optional finalizer that runs when the flow has collected everything it
  /// needs (or the user confirmed the confirm sheet). Typically a thin
  /// wrapper around the category's `create` repository call. When null, the
  /// flow goes straight to [FlowComplete] without a network hop.
  final FlowSubmitter<D> Function()? submitterFactory;
}

class CategoryRegistry {
  CategoryRegistry._();

  // Stored builders accept FlowData; the typed builder is wrapped on register.
  // Casting CategoryRegistration<MeetingData> → CategoryRegistration<FlowData>
  // would compile but blow up at call time, since function parameter types
  // are contravariant.
  static final Map<CategoryId, _ErasedConfirmSheetBuilder> _confirmSheets = {};
  static final Map<CategoryId, _ErasedSuccessSheetBuilder> _successSheets = {};
  // Erased to FlowSubmitter<FlowData> at registration so the bloc can look
  // one up by CategoryId without type plumbing. The closure captures the
  // typed FlowSubmitter<D> and casts at call time.
  static final Map<CategoryId, FlowSubmitter<FlowData> Function()>
      _submitterFactories = {};

  static void register<D extends FlowData>(
    CategoryRegistration<D> registration,
  ) {
    final id = registration.definition.categoryId;
    _confirmSheets[id] =
        (ctx, data, onEditStep) => registration.confirmSheetBuilder(
              ctx,
              data as D,
              onEditStep,
            );
    final success = registration.successSheetBuilder;
    if (success != null) {
      _successSheets[id] = (ctx, data) => success(ctx, data as D);
    }
    final submitter = registration.submitterFactory;
    if (submitter != null) {
      _submitterFactories[id] = () => _ErasedSubmitter<D>(submitter());
    }
  }

  static Widget buildConfirmSheet(
    BuildContext context,
    CategoryId categoryId,
    FlowData data,
    OnEditStep onEditStep,
  ) {
    final builder = _confirmSheets[categoryId];
    assert(
      builder != null,
      '[CategoryRegistry] No category registered for "${categoryId.id}". '
      'Call CategoryRegistry.register(...) in main().',
    );
    return builder!(context, data, onEditStep);
  }

  /// Returns null when the category hasn't registered a success sheet — the
  /// host falls back to popping immediately on FlowComplete.
  static Widget? buildSuccessSheet(
    BuildContext context,
    CategoryId categoryId,
    FlowData data,
  ) {
    final builder = _successSheets[categoryId];
    if (builder == null) return null;
    return builder(context, data);
  }

  /// Resolves the registered submitter for [categoryId], or null when the
  /// category has no backend hook. Used by [FlowBloc] at construction.
  static FlowSubmitter<FlowData>? tryBuildSubmitter(CategoryId categoryId) {
    final factory = _submitterFactories[categoryId];
    if (factory == null) return null;
    return factory();
  }

  @visibleForTesting
  static void clear() {
    _confirmSheets.clear();
    _successSheets.clear();
    _submitterFactories.clear();
  }
}

/// Adapter that lets the registry store typed submitters in an erased map
/// without bloating each call site. The bloc sees `FlowSubmitter<FlowData>`;
/// inside, the typed submitter does the real work.
class _ErasedSubmitter<D extends FlowData> implements FlowSubmitter<FlowData> {
  const _ErasedSubmitter(this._inner);

  final FlowSubmitter<D> _inner;

  @override
  Future<FlowData> submit(FlowData data) => _inner.submit(data as D);
}
