import 'package:flow_engine/flow_engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Throwaway dev page. Drop FlowEngineDemoPage anywhere in your nav, press a
// button, watch the FSM run. Replace with your real screen when ready —
// nothing else in the engine depends on this file.

bool _registered = false;

void _ensureRegistered() {
  if (_registered) return;
  _registered = true;

  Bloc.observer = const FlowBlocObserver();
  GptExtractors.use(const MockGptExtractorService());

  // Step widgets
  StepRegistry.register(
      'social.subcategory', (c) => SubcategoryStepWidget(ctx: c));
  StepRegistry.register('social.contact', (c) => ContactStepWidget(ctx: c));
  StepRegistry.register('social.date', (c) => DateStepWidget(ctx: c));
  StepRegistry.register('social.time', (c) => TimeStepWidget(ctx: c));
  StepRegistry.register('social.location', (c) => LocationStepWidget(ctx: c));
  StepRegistry.register('social.notes', (c) => NotesStepWidget(ctx: c));
  StepRegistry.register('finance.goal', (c) => GoalStepWidget(ctx: c));
  StepRegistry.register('finance.budget', (c) => BudgetStepWidget(ctx: c));
  StepRegistry.register('finance.notes', (c) => NotesStepWidget(ctx: c));
  StepRegistry.register('tasks.title', (c) => TitleStepWidget(ctx: c));
  StepRegistry.register('tasks.due_date', (c) => DateStepWidget(ctx: c));
  StepRegistry.register('tasks.priority', (c) => PriorityStepWidget(ctx: c));
  StepRegistry.register('relax.habit_name', (c) => HabitNameStepWidget(ctx: c));
  StepRegistry.register('relax.date', (c) => DateStepWidget(ctx: c));
  StepRegistry.register('relax.time_range', (c) => TimeRangeStepWidget(ctx: c));
  StepRegistry.register('relax.notes', (c) => NotesStepWidget(ctx: c));

  // Category confirm sheets
  CategoryRegistry.register<MeetingData>(
    CategoryRegistration<MeetingData>(
      definition: const MeetingFlowDefinition(),
      confirmSheetBuilder: (_, data, onConfirm, onEdit) => ConfirmationSheet(
        data: data,
        onConfirm: onConfirm,
        onEdit: onEdit,
      ),
    ),
  );
  CategoryRegistry.register<FinanceData>(
    CategoryRegistration<FinanceData>(
      definition: const FinanceFlowDefinition(),
      confirmSheetBuilder: (_, data, onConfirm, onEdit) => FinanceConfirmSheet(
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

class FlowEngineDemoPage extends StatelessWidget {
  const FlowEngineDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    //TODO (Rahim) : Ignore for now, will be removed within next interation. For demo purpose only
    _ensureRegistered();
    return Scaffold(
      appBar: AppBar(title: const Text('Flow engine — demo')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Each button opens a runtime screen wired to a FlowBloc.'),
          const SizedBox(height: 16),
          _Btn(
            label: 'Social — start fresh',
            onTap: () => _push<MeetingData>(
              context,
              const MeetingFlowDefinition(),
            ),
          ),
          _Btn(
            label: 'Social — preseeded (partial: subcategory + raw name)',
            onTap: () => _push<MeetingData>(
              context,
              const MeetingFlowDefinition(),
              preseed: const MeetingData(
                subcategory: 'family',
                rawContactName: 'Amanda',
                source: InputSource.voice,
              ),
            ),
          ),
          _Btn(
            label: 'Social — preseeded (complete: jump straight to confirm)',
            onTap: () => _push<MeetingData>(
              context,
              const MeetingFlowDefinition(),
              preseed: MeetingData(
                subcategory: 'family',
                contact: const Contact(id: '1', name: 'Amanda'),
                scheduledDate: DateTime.now().add(const Duration(days: 1)),
                scheduledTime: const TimeOfDay(hour: 18, minute: 0),
                source: InputSource.voice,
              ),
            ),
          ),
          const Divider(),
          _Btn(
            label: 'Finance — start fresh',
            onTap: () => _push<FinanceData>(
              context,
              const FinanceFlowDefinition(),
            ),
          ),
          _Btn(
            label: 'Tasks — start fresh',
            onTap: () => _push<TaskData>(
              context,
              const TaskFlowDefinition(),
            ),
          ),
          _Btn(
            label: 'Relax — start fresh',
            onTap: () => _push<RelaxData>(
              context,
              const RelaxFlowDefinition(),
            ),
          ),
        ],
      ),
    );
  }

  void _push<D extends FlowData>(
    BuildContext context,
    FlowDefinition<D> definition, {
    D? preseed,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => _FlowRuntimeScreen<D>(
          definition: definition,
          preseed: preseed,
        ),
      ),
    );
  }
}

class _Btn extends StatelessWidget {
  const _Btn({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: ElevatedButton(onPressed: onTap, child: Text(label)),
      );
}

class _FlowRuntimeScreen<D extends FlowData> extends StatefulWidget {
  const _FlowRuntimeScreen({required this.definition, this.preseed});

  final FlowDefinition<D> definition;
  final D? preseed;

  @override
  State<_FlowRuntimeScreen<D>> createState() => _FlowRuntimeScreenState<D>();
}

class _FlowRuntimeScreenState<D extends FlowData>
    extends State<_FlowRuntimeScreen<D>> {
  late final FlowBloc<D> _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = FlowBloc<D>(definition: widget.definition);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.preseed != null) {
        _bloc.startWithData(widget.preseed as D);
      } else {
        _bloc.start();
      }
    });
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.definition.categoryId} flow')),
      body: SafeArea(
        child: BlocConsumer<FlowBloc<D>, FlowState<D>>(
          bloc: _bloc,
          listener: (ctx, state) {
            if (state is FlowComplete<D>) {
              ScaffoldMessenger.of(ctx).showSnackBar(
                SnackBar(
                  content: Text('Saved: ${state.finalData.toJson()}'),
                  duration: const Duration(seconds: 5),
                ),
              );
              Navigator.of(ctx).maybePop();
            } else if (state is FlowIdle<D>) {
              Navigator.of(ctx).maybePop();
            }
          },
          builder: (ctx, state) => Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _DebugBar<D>(state: state),
                const Divider(),
                Expanded(child: _body(ctx, state)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _body(BuildContext ctx, FlowState<D> state) => switch (state) {
        FlowIdle<D>() => const Center(child: Text('Idle — popping')),
        FlowActive<D>() => SingleChildScrollView(
            child: StepRegistry.resolve(
              FlowStepContext(
                step: state.currentStep,
                data: state.collectedData,
                config: state.config,
                onSubmit: (payload, {source = InputSource.keyboard}) =>
                    _bloc.add(StepCompleted(payload, source: source)),
                onBack: () => _bloc.add(const BackRequested()),
                onSkip: state.currentStep.isOptional
                    ? () => _bloc.add(const StepSkipped())
                    : null,
              ),
            ),
          ),
        FlowReadyToConfirm<D>() => SingleChildScrollView(
            child: CategoryRegistry.buildConfirmSheet(
              ctx,
              widget.definition.categoryId,
              state.finalData,
              () => _bloc.add(const FlowConfirmed()),
              () => ScaffoldMessenger.of(ctx).showSnackBar(
                const SnackBar(
                  content: Text('Edit — wire this to your screen later'),
                ),
              ),
            ),
          ),
        FlowFailed<D>() => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Error: ${state.reason}'),
              if (state.isRecoverable)
                TextButton(
                  onPressed: () => _bloc.startWithData(state.partialData),
                  child: const Text('Retry from recovery step'),
                ),
              TextButton(
                onPressed: () => _bloc.add(const FlowReset()),
                child: const Text('Reset'),
              ),
            ],
          ),
        FlowComplete<D>() => const Center(child: Text('Complete — popping')),
      };
}

class _DebugBar<D extends FlowData> extends StatelessWidget {
  const _DebugBar({required this.state});

  final FlowState<D> state;

  @override
  Widget build(BuildContext context) {
    final detail = switch (state) {
      FlowIdle<D>() => 'idle',
      final FlowActive<D> s => 'step: ${s.currentStep.id}\n'
          'backStack: ${s.backStack.map((step) => step.id).join(' → ')}\n'
          'data: ${s.collectedData.toJson()}',
      final FlowReadyToConfirm<D> s => 'data: ${s.finalData.toJson()}',
      final FlowComplete<D> s => 'final: ${s.finalData.toJson()}',
      final FlowFailed<D> s => 'reason: ${s.reason}',
    };
    return Text(
      'state: ${state.runtimeType}\n$detail',
      style: const TextStyle(fontFamily: 'monospace', fontSize: 11),
    );
  }
}
