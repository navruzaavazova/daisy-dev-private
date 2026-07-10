import 'package:actions/actions.dart';
import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:main/home_summary/data/activity_rings_service.dart';
import 'package:main/home_summary/data/adapters/event_snapshot_adapter.dart';
import 'package:main/home_summary/data/adapters/health_snapshot_adapter.dart';
import 'package:main/home_summary/data/adapters/task_snapshot_adapter.dart';
import 'package:main/home_summary/data/category_resolver.dart';
import 'package:main/home_summary/data/generator/home_summary_generator.dart';
import 'package:main/home_summary/data/store/home_summary_store.dart';
import 'package:main/home_summary/domain/adapter/category_snapshot_adapter.dart';
import 'package:main/home_summary/domain/projector/snapshot_projector.dart';
import 'package:main/home_summary/presentation/bloc/home_summary_bloc.dart';
import 'package:network/network.dart';

/// Wires the home summary.
///
/// Adding a category later is a one-line change to [_adapters] — nothing else
/// in the pipeline knows how many categories exist.
class HomeSummaryDiModule extends BaseDiModule {
  const HomeSummaryDiModule();

  @override
  void initModule(GetIt getIt) {
    getIt.registerLazySingleton<HomeSummaryStore>(
      () => HomeSummaryStore(localStorage: getIt<LocalStorage>()),
    );

    // Stateless channel client; iOS-only, and null-returning everywhere else.
    getIt.registerLazySingleton<ActivityRingsService>(
      AppleActivityRingsService.new,
    );

    // Singleton: the backend's category table is fetched once per process and
    // shared by every adapter, rather than re-requested on each projection.
    getIt.registerLazySingleton<CategoryResolver>(
      () => CategoryResolver(getCategories: getIt<GetCategoriesUseCase>()),
    );

    getIt.registerFactory<SnapshotProjector>(
      () => SnapshotProjector(
        adapters: _adapters(getIt),
        // A source failing degrades the summary silently for the user, so it
        // must be loud in the dashboard instead.
        crashReporter: getIt<CrashReporter>(),
      ),
    );

    getIt.registerFactory<HomeSummaryBloc>(
      () => HomeSummaryBloc(
        projector: getIt<SnapshotProjector>(),
        store: getIt<HomeSummaryStore>(),
        mutationSignal: getIt<MutationSignal>(),
        generator: _generatorOrNull(getIt),
      ),
    );
  }

  List<CategorySnapshotAdapter> _adapters(GetIt getIt) => [
        TaskSnapshotAdapter(
          getTasks: getIt<GetTasksUseCase>(),
          categories: getIt<CategoryResolver>(),
        ),
        EventSnapshotAdapter(
          getEvents: getIt<GetEventsListUseCase>(),
          categories: getIt<CategoryResolver>(),
        ),
        // Backend-backed, so no HealthKit permission prompt on home load, and
        // no dependency on health_sports (which would close a package cycle).
        // The rings are read directly from HealthKit because that is the only
        // place a user's goal exists — a query, never an authorization request,
        // so it stays silent when access was never granted.
        HealthSnapshotAdapter(
          getHealthStats: getIt<HealthStatsUseCase>(),
          activityRings: getIt<ActivityRingsService>(),
        ),
      ];

  /// Resolving [OpenAiSpeechService] throws when `OPENAI_API_KEY` is unset, so
  /// check first rather than letting a keyless dev build crash the home screen.
  /// Without a generator the summary is simply deterministic — still correct.
  HomeSummaryGenerator? _generatorOrNull(GetIt getIt) {
    const apiKey = String.fromEnvironment('OPENAI_API_KEY');
    if (apiKey.isEmpty) return null;

    return HomeSummaryGenerator(service: getIt<OpenAiSpeechService>());
  }
}
