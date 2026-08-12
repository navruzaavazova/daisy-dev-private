import 'package:actions/actions.dart';
import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:flow_engine/flow_engine.dart';
import 'package:flutter/widgets.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';
import 'package:network/network.dart';

class FlowEngineBootstrap {
  const FlowEngineBootstrap({
    this.useMockIntentExtractor = false,
  });

  // Whole-transcript classifier fired in the listening shell (one mic press →
  // category + structured fields). Real backend AI by default — that's the path
  // the user enters from the home FAB.
  final bool useMockIntentExtractor;

  static bool _initialized = false;

  static void initialize(
    GetIt getIt, {
    bool useMockIntentExtractor = false,
  }) {
    if (_initialized) return;
    _initialized = true;

    Bloc.observer = const FlowBlocObserver();

    // Per-step voice extraction (date/time/amount/…) goes through the backend
    // AI bridge (/ai/complete, daisy_* operations). Any failure returns null,
    // so the user just picks the value by hand — no fabricated fallbacks.
    GptExtractors.use(
      BackendGptExtractorService(getIt<AiBridgeService>()),
    );

    // Transcription goes through the bridge (/ai/transcribe).
    if (!getIt.isRegistered<WhisperService>()) {
      getIt.registerFactory<WhisperService>(
        () => BackendWhisperService(getIt<AiBridgeService>()),
      );
    }

    if (!getIt.isRegistered<IntentExtractor>()) {
      if (useMockIntentExtractor) {
        getIt.registerFactory<IntentExtractor>(
          () => const MockIntentExtractor(),
        );
      } else {
        // Intent classification goes through the backend AI bridge
        // (/ai/complete, operation: daisy_intent).
        getIt.registerFactory<IntentExtractor>(
          () => BackendIntentExtractor(getIt<AiBridgeService>()),
        );
      }
    }

    _registerSubmitters(getIt);
    _registerBlocs(getIt);
    _registerSteps();
    _registerCategories(getIt);

    // Connections data → domain stack, consumed by the social contact step.
    // ApiService is already registered by CoreDiModule at this point.
    const ConnectionsDiModule().initModule(getIt);

    // Groups data → domain stack, consumed by the social subcategory step.
    const GroupsDiModule().initModule(getIt);
  }

  /// FlowSubmitter implementations are registered globally (not via per-screen
  /// DiScopeWidgets) because they're consulted by FlowBloc at flow-finalize
  /// time, which can happen from any entry point (intent flow, picker flow,
  /// etc.) — not just the screen that owns the category's bloc.
  static void _registerSubmitters(GetIt getIt) {
    if (!getIt.isRegistered<TaskFlowSubmitter>()) {
      getIt.registerFactory<TaskFlowSubmitter>(
        () => TaskFlowSubmitter(
          repository: TasksRepositoryImpl(
            remoteDataSource: TasksRemoteDataSource(
              apiService: getIt<ApiService>(),
            ),
            calendarSync: getIt<TaskCalendarSyncService>(),
          ),
        ),
      );
    }

    if (!getIt.isRegistered<MeetingFlowSubmitter>()) {
      getIt.registerFactory<MeetingFlowSubmitter>(
        () => MeetingFlowSubmitter(apiService: getIt<ApiService>()),
      );
    }

    if (!getIt.isRegistered<FinanceGoalFlowSubmitter>()) {
      getIt.registerFactory<FinanceGoalFlowSubmitter>(
        () => FinanceGoalFlowSubmitter(apiService: getIt<ApiService>()),
      );
    }

    if (!getIt.isRegistered<RelaxSessionSubmitter>()) {
      // The relaxation stack is built inline rather than through
      // RelaxationDiModule: that module registers unguarded, so calling it
      // here would clash with the screen scopes that already run it.
      getIt.registerFactory<RelaxSessionSubmitter>(
        () => RelaxSessionSubmitter(
          createSession: CreateRelaxationSessionUseCase(
            repository: RelaxationRepositoryImpl(
              remoteDataSource: RelaxationRemoteDataSource(
                apiService: getIt<ApiService>(),
              ),
            ),
          ),
        ),
      );
    }
  }

  static void _registerBlocs(GetIt getIt) {
    getIt
      ..registerFactory<FlowBloc<MeetingData>>(
        () => FlowBloc<MeetingData>(
          definition: const MeetingFlowDefinition(),
        ),
      )
      ..registerFactory<FlowBloc<FinanceData>>(
        () => FlowBloc<FinanceData>(
          definition: const FinanceFlowDefinition(),
        ),
      )
      ..registerFactory<FlowBloc<TaskData>>(
        () => FlowBloc<TaskData>(
          definition: const TaskFlowDefinition(),
        ),
      )
      ..registerFactory<FlowBloc<RelaxData>>(
        () => FlowBloc<RelaxData>(
          definition: const RelaxFlowDefinition(),
        ),
      );
  }

  static void _registerSteps() {
    StepRegistry.register('social.subcategory', (c) => SubcategoryStepWidget(ctx: c));
    StepRegistry.register('social.contact', (c) => ContactStepWidget(ctx: c));
    // Date + title reuse the task flow's widgets (same collect-time UX); the
    // social definition tunes them via config (hint, minWords, date chip).
    StepRegistry.register('social.date', (c) => TaskDateStepWidget(ctx: c));
    StepRegistry.register('social.title', (c) => TitleStepWidget(ctx: c));
    StepRegistry.register('social.time', (c) => TimeStepWidget(ctx: c));
    // Notes combines a free-text field (+ voice prefill) with the quick
    // suggestion grid — picking a suggestion pre-fills the notes.
    StepRegistry.register('social.notes', (c) => NotesSuggestionStepWidget(ctx: c));

    // Finance
    StepRegistry.register('finance.goal', (c) => GoalStepWidget(ctx: c));
    StepRegistry.register('finance.budget', (c) => BudgetStepWidget(ctx: c));

    // Tasks
    StepRegistry.register('tasks.due_date', (c) => TaskDateStepWidget(ctx: c));
    StepRegistry.register('tasks.time', (c) => TaskTimeStepWidget(ctx: c));
    StepRegistry.register('tasks.title', (c) => TitleStepWidget(ctx: c));
    StepRegistry.register('tasks.priority', (c) => PriorityStepWidget(ctx: c));

    // Relax — the title reuses the tasks widget (its 3-word gate is relaxed to
    // 1 via config extras); the subcategory step doubles as the summary.
    StepRegistry.register('relax.title', (c) => TitleStepWidget(ctx: c));
    StepRegistry.register('relax.time_range', (c) => TimeRangeStepWidget(ctx: c));
    StepRegistry.register('relax.kind', (c) => RelaxSummaryStepWidget(ctx: c));
  }

  // Успешный сабмит = израсходованная ИИ-сессия: оборачиваем каждый
  // submitter репортом лимита на бэк. Упавший сабмит ничего не репортит.
  static FlowSubmitter<D> _withUsageReporting<D extends FlowData>(
    GetIt getIt,
    FlowSubmitter<D> inner,
    CategoryId category,
  ) =>
      UsageReportingSubmitter<D>(
        inner: inner,
        report: getIt<ReportAiUsageUseCase>(),
        category: category.id,
      );

  static void _registerCategories(GetIt getIt) {
    CategoryRegistry.register<MeetingData>(
      CategoryRegistration<MeetingData>(
        definition: const MeetingFlowDefinition(),
        confirmSheetBuilder: (_, data, onEditStep) => ConfirmationSheet(
          data: data,
          onEditStep: onEditStep,
        ),
        successSheetBuilder: (_, data) => MeetingSuccessSheet(data: data),
        submitterFactory: () => _withUsageReporting(
          getIt,
          getIt<MeetingFlowSubmitter>(),
          CategoryId.social,
        ),
      ),
    );
    CategoryRegistry.register<FinanceData>(
      CategoryRegistration<FinanceData>(
        definition: const FinanceFlowDefinition(),
        confirmSheetBuilder: (_, data, onEditStep) => FinanceConfirmSheet(
          data: data,
          onEditStep: onEditStep,
        ),
        successSheetBuilder: (_, data) => FinanceSuccessSheet(data: data),
        submitterFactory: () => _withUsageReporting(
          getIt,
          getIt<FinanceGoalFlowSubmitter>(),
          CategoryId.finance,
        ),
      ),
    );
    CategoryRegistry.register<TaskData>(
      CategoryRegistration<TaskData>(
        definition: const TaskFlowDefinition(),
        confirmSheetBuilder: (_, data, onEditStep) => TaskConfirmSheet(
          data: data,
          onEditStep: onEditStep,
        ),
        successSheetBuilder: (_, data) => TaskSuccessSheet(data: data),
        submitterFactory: () => _withUsageReporting(
          getIt,
          getIt<TaskFlowSubmitter>(),
          CategoryId.tasks,
        ),
      ),
    );
    CategoryRegistry.register<RelaxData>(
      CategoryRegistration<RelaxData>(
        definition: const RelaxFlowDefinition(),
        // Never built: the relax flow sets requiresConfirmation=false, so the
        // summary step's "Add Activity" commits directly and the success sheet
        // follows. The field is still required by the registration contract.
        confirmSheetBuilder: (_, __, ___) => const SizedBox.shrink(),
        successSheetBuilder: (_, data) => RelaxSuccessSheet(data: data),
        submitterFactory: () => _withUsageReporting(
          getIt,
          getIt<RelaxSessionSubmitter>(),
          CategoryId.relax,
        ),
      ),
    );
  }
}
