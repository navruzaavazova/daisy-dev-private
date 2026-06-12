import 'package:actions/actions.dart';
import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:flow_engine/flow_engine.dart';
import 'package:network/network.dart';

class FlowEngineBootstrap {
  const FlowEngineBootstrap({
    this.useMockGptExtractors = true,
    this.useMockIntentExtractor = false,
  });

  // Per-step field extractors fired during an active flow (one mic press →
  // one field). Mocked by default until the per-step prompts are written.
  final bool useMockGptExtractors;

  // Whole-transcript classifier fired in the listening shell (one mic press →
  // category + structured fields). Real OpenAI by default — that's the path
  // the user enters from the home FAB.
  final bool useMockIntentExtractor;

  static bool _initialized = false;

  static void initialize(
    GetIt getIt, {
    bool useMockGptExtractors = true,
    bool useMockIntentExtractor = false,
  }) {
    if (_initialized) return;
    _initialized = true;

    Bloc.observer = const FlowBlocObserver();

    if (useMockGptExtractors) {
      GptExtractors.use(const MockGptExtractorService());
    }

    if (!getIt.isRegistered<WhisperService>()) {
      getIt.registerFactory<WhisperService>(
        () => OpenAiWhisperService(getIt<OpenAiSpeechService>()),
      );
    }

    if (!getIt.isRegistered<IntentExtractor>()) {
      if (useMockIntentExtractor) {
        getIt.registerFactory<IntentExtractor>(
          () => const MockIntentExtractor(),
        );
      } else {
        getIt.registerFactory<IntentExtractor>(
          () => OpenAiIntentExtractor(getIt<OpenAiSpeechService>()),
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
    StepRegistry.register(
        'social.subcategory', (c) => SubcategoryStepWidget(ctx: c));
    StepRegistry.register('social.contact', (c) => ContactStepWidget(ctx: c));
    // Date + title reuse the task flow's widgets (same collect-time UX); the
    // social definition tunes them via config (hint, minWords, date chip).
    StepRegistry.register('social.date', (c) => TaskDateStepWidget(ctx: c));
    StepRegistry.register('social.title', (c) => TitleStepWidget(ctx: c));
    StepRegistry.register('social.time', (c) => TimeStepWidget(ctx: c));
    // Notes combines a free-text field (+ voice prefill) with the quick
    // suggestion grid — picking a suggestion pre-fills the notes.
    StepRegistry.register(
        'social.notes', (c) => NotesSuggestionStepWidget(ctx: c));

    // Finance
    StepRegistry.register('finance.goal', (c) => GoalStepWidget(ctx: c));
    StepRegistry.register('finance.budget', (c) => BudgetStepWidget(ctx: c));
    StepRegistry.register('finance.notes', (c) => NotesStepWidget(ctx: c));

    // Tasks
    StepRegistry.register('tasks.due_date', (c) => TaskDateStepWidget(ctx: c));
    StepRegistry.register('tasks.title', (c) => TitleStepWidget(ctx: c));
    StepRegistry.register('tasks.priority', (c) => PriorityStepWidget(ctx: c));

    // Relax
    StepRegistry.register(
        'relax.habit_name', (c) => HabitNameStepWidget(ctx: c));
    StepRegistry.register('relax.date', (c) => DateStepWidget(ctx: c));
    StepRegistry.register(
        'relax.time_range', (c) => TimeRangeStepWidget(ctx: c));
    StepRegistry.register('relax.notes', (c) => NotesStepWidget(ctx: c));
  }

  static void _registerCategories(GetIt getIt) {
    CategoryRegistry.register<MeetingData>(
      CategoryRegistration<MeetingData>(
        definition: const MeetingFlowDefinition(),
        // Kept for the registration contract but never shown — the social flow
        // sets requiresConfirmation=false, so it submits directly and shows the
        // success sheet instead of a confirm/edit review.
        confirmSheetBuilder: (_, data, onConfirm, onEdit) => ConfirmationSheet(
          data: data,
          onConfirm: onConfirm,
          onEdit: onEdit,
        ),
        successSheetBuilder: (_, data) => MeetingSuccessSheet(data: data),
        submitterFactory: () => getIt<MeetingFlowSubmitter>(),
      ),
    );
    CategoryRegistry.register<FinanceData>(
      CategoryRegistration<FinanceData>(
        definition: const FinanceFlowDefinition(),
        confirmSheetBuilder: (_, data, onConfirm, onEdit) =>
            FinanceConfirmSheet(
          data: data,
          onConfirm: onConfirm,
          onEdit: onEdit,
        ),
      ),
    );
    CategoryRegistry.register<TaskData>(
      CategoryRegistration<TaskData>(
        definition: const TaskFlowDefinition(),
        confirmSheetBuilder: (_, data, onConfirm, onEdit) => TaskConfirmSheet(
          data: data,
          onConfirm: onConfirm,
          onEdit: onEdit,
        ),
        successSheetBuilder: (_, data) => TaskSuccessSheet(data: data),
        submitterFactory: () => getIt<TaskFlowSubmitter>(),
      ),
    );
    CategoryRegistry.register<RelaxData>(
      CategoryRegistration<RelaxData>(
        definition: const RelaxFlowDefinition(),
        confirmSheetBuilder: (_, data, onConfirm, onEdit) => RelaxConfirmSheet(
          data: data,
          onConfirm: onConfirm,
          onEdit: onEdit,
        ),
      ),
    );
  }
}
