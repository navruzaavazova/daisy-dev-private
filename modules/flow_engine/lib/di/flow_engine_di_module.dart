import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:flow_engine/category_registry.dart';
import 'package:flow_engine/features/finance/finance_flow_data.dart';
import 'package:flow_engine/features/finance/finance_flow_definition.dart';
import 'package:flow_engine/features/finance/steps/budget_step_widget.dart';
import 'package:flow_engine/features/finance/steps/finance_confirm_sheet.dart';
import 'package:flow_engine/features/finance/steps/goal_step_widget.dart';
import 'package:flow_engine/features/relax/relax_flow_data.dart';
import 'package:flow_engine/features/relax/relax_flow_definition.dart';
import 'package:flow_engine/features/relax/steps/habit_name_step_widget.dart';
import 'package:flow_engine/features/relax/steps/relax_confirm_sheet.dart';
import 'package:flow_engine/features/relax/steps/time_range_step_widget.dart';
import 'package:flow_engine/features/social/meeting_flow_data.dart';
import 'package:flow_engine/features/social/meeting_flow_definition.dart';
import 'package:flow_engine/features/social/steps/confirm_sheet.dart';
import 'package:flow_engine/features/social/steps/contact_step_widget.dart';
import 'package:flow_engine/features/social/steps/date_step_widget.dart';
import 'package:flow_engine/features/social/steps/location_step_widget.dart';
import 'package:flow_engine/features/social/steps/notes_step_widget.dart';
import 'package:flow_engine/features/social/steps/subcategory_step_widget.dart';
import 'package:flow_engine/features/social/steps/time_step_widget.dart';
import 'package:flow_engine/features/tasks/steps/priority_step_widget.dart';
import 'package:flow_engine/features/tasks/steps/task_confirm_sheet.dart';
import 'package:flow_engine/features/tasks/steps/title_step_widget.dart';
import 'package:flow_engine/features/tasks/task_flow_data.dart';
import 'package:flow_engine/features/tasks/task_flow_definition.dart';
import 'package:flow_engine/flow_bloc.dart';
import 'package:flow_engine/flow_bloc_observer.dart';
import 'package:flow_engine/services/gpt_extractor_service.dart';
import 'package:flow_engine/services/whisper_service.dart';
import 'package:flow_engine/step_registry.dart';

class FlowEngineDiModule extends BaseDiModule {
  const FlowEngineDiModule({this.useMockExtractors = true});

  final bool useMockExtractors;

  @override
  void initModule(GetIt getIt) {
    Bloc.observer = const FlowBlocObserver();

    if (useMockExtractors) {
      GptExtractors.use(const MockGptExtractorService());
    }

    if (!getIt.isRegistered<WhisperService>()) {
      getIt.registerFactory<WhisperService>(
        () => OpenAiWhisperService(getIt<OpenAiSpeechService>()),
      );
    }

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

    _registerSteps();
    _registerCategories();
  }

  void _registerSteps() {
    // Social
    StepRegistry.register(
      'social.subcategory',
      (ctx) => SubcategoryStepWidget(ctx: ctx),
    );
    StepRegistry.register(
      'social.contact',
      (ctx) => ContactStepWidget(ctx: ctx),
    );
    StepRegistry.register(
      'social.date',
      (ctx) => DateStepWidget(ctx: ctx),
    );
    StepRegistry.register(
      'social.time',
      (ctx) => TimeStepWidget(ctx: ctx),
    );
    StepRegistry.register(
      'social.location',
      (ctx) => LocationStepWidget(ctx: ctx),
    );
    StepRegistry.register(
      'social.notes',
      (ctx) => NotesStepWidget(ctx: ctx),
    );

    // Finance
    StepRegistry.register(
      'finance.goal',
      (ctx) => GoalStepWidget(ctx: ctx),
    );
    StepRegistry.register(
      'finance.budget',
      (ctx) => BudgetStepWidget(ctx: ctx),
    );
    StepRegistry.register(
      'finance.notes',
      (ctx) => NotesStepWidget(ctx: ctx),
    );

    // Tasks
    StepRegistry.register(
      'tasks.title',
      (ctx) => TitleStepWidget(ctx: ctx),
    );
    StepRegistry.register(
      'tasks.due_date',
      (ctx) => DateStepWidget(ctx: ctx),
    );
    StepRegistry.register(
      'tasks.priority',
      (ctx) => PriorityStepWidget(ctx: ctx),
    );

    // Relax
    StepRegistry.register(
      'relax.habit_name',
      (ctx) => HabitNameStepWidget(ctx: ctx),
    );
    StepRegistry.register(
      'relax.date',
      (ctx) => DateStepWidget(ctx: ctx),
    );
    StepRegistry.register(
      'relax.time_range',
      (ctx) => TimeRangeStepWidget(ctx: ctx),
    );
    StepRegistry.register(
      'relax.notes',
      (ctx) => NotesStepWidget(ctx: ctx),
    );
  }

  void _registerCategories() {
    CategoryRegistry.register<MeetingData>(
      CategoryRegistration<MeetingData>(
        definition: const MeetingFlowDefinition(),
        confirmSheetBuilder: (ctx, data, onConfirm, onEdit) =>
            ConfirmationSheet(
          data: data,
          onConfirm: onConfirm,
          onEdit: onEdit,
        ),
      ),
    );
    CategoryRegistry.register<FinanceData>(
      CategoryRegistration<FinanceData>(
        definition: const FinanceFlowDefinition(),
        confirmSheetBuilder: (ctx, data, onConfirm, onEdit) =>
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
        confirmSheetBuilder: (ctx, data, onConfirm, onEdit) => TaskConfirmSheet(
          data: data,
          onConfirm: onConfirm,
          onEdit: onEdit,
        ),
      ),
    );
    CategoryRegistry.register<RelaxData>(
      CategoryRegistration<RelaxData>(
        definition: const RelaxFlowDefinition(),
        confirmSheetBuilder: (ctx, data, onConfirm, onEdit) => RelaxConfirmSheet(
          data: data,
          onConfirm: onConfirm,
          onEdit: onEdit,
        ),
      ),
    );
  }
}
