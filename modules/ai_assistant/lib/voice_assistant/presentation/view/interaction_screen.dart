import 'dart:async';

import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:flow_engine/flow_engine.dart';
import 'package:flutter/material.dart';

class InteractionScreen<D extends FlowData> extends StatelessWidget {
  const InteractionScreen({
    this.definition,
    this.initialData,
    this.onComplete,
    super.key,
  });

  final FlowDefinition<D>? definition;
  final D? initialData;
  final void Function(BuildContext context, D data)? onComplete;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ListeningCubit>(
      create: (_) => ListeningCubit(
        audio: GetIt.I<AudioRecordService>(),
        whisper: GetIt.I<WhisperService>(),
      ),
      child: _InteractionView<D>(
        definition: definition,
        initialData: initialData,
        onComplete: onComplete,
      ),
    );
  }
}

class _InteractionView<D extends FlowData> extends StatefulWidget {
  const _InteractionView({
    this.definition,
    this.initialData,
    this.onComplete,
  });

  final FlowDefinition<D>? definition;
  final D? initialData;
  final void Function(BuildContext context, D data)? onComplete;

  @override
  State<_InteractionView<D>> createState() => _InteractionViewState<D>();
}

class _InteractionViewState<D extends FlowData>
    extends State<_InteractionView<D>> with SingleTickerProviderStateMixin {
  FlowBloc<D>? _bloc;
  CategoryId? _categoryId;
  late final AnimationController _petalController;

  final IntentExtractor _intentExtractor = GetIt.I<IntentExtractor>();
  static const _router = IntentRouter();

  final TextEditingController _textController = TextEditingController();
  final FocusNode _textFocus = FocusNode();

  StreamSubscription<String>? _transcriptSub;

  @override
  void initState() {
    super.initState();
    _petalController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );

    _transcriptSub = context.read<ListeningCubit>().transcripts.listen(
          _handleTranscript,
        );

    final definition = widget.definition;
    if (definition != null) {
      final bloc = FlowBloc<D>(definition: definition);
      _bloc = bloc;
      _categoryId = definition.categoryId;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final seed = widget.initialData;
        if (seed != null) {
          bloc.startWithData(seed);
        } else {
          bloc.start();
        }
      });
    }
  }

  @override
  void dispose() {
    _transcriptSub?.cancel();
    _petalController.dispose();
    _textController.dispose();
    _textFocus.dispose();
    _bloc?.close();
    super.dispose();
  }

  // ── Transcript handler (one-shot signal from ListeningCubit) ────────────

  Future<void> _handleTranscript(String transcript) async {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Heard: "$transcript"')),
    );
    final bloc = _bloc;
    if (bloc == null) {
      await _resolveCategoryAndStartFlow(transcript);
    } else {
      final state = bloc.state;
      if (state is FlowActive<D>) {
        final payload = await VoiceStepProcessor.process(
          step: state.currentStep,
          transcript: transcript,
        );
        if (payload != null && mounted) {
          bloc.add(StepCompleted(payload, source: InputSource.voice));
        }
      }
    }
  }

  Future<void> _resolveCategoryAndStartFlow(String transcript) async {
    IntentResult intent;
    try {
      intent = await _intentExtractor.extract(transcript);
    } on Exception catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Intent extraction failed: $e')),
        );
      }
      return;
    }
    if (!mounted) return;

    final outcome = _router.route(intent);

    FlowBloc<FlowData>? newBloc;
    CategoryId? newCategoryId;

    switch (outcome) {
      case StartFresh():
        newBloc = outcome.startBloc();
        newCategoryId = outcome.categoryId;
      case StartPreseeded():
        newBloc = outcome.startBloc();
        newCategoryId = outcome.categoryId;
      case RetryVoice():
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Didn't catch that — try again")),
        );
      case Unrecognized():
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Couldn't categorize what you said"),
          ),
        );
    }

    if (newBloc != null) {
      final widened = newBloc as FlowBloc<D>;
      final previous = _bloc;
      setState(() {
        _bloc = widened;
        _categoryId = newCategoryId;
      });
      previous?.close();
    }
  }

  // ── Keyboard / text-mode handlers (listening shell only) ────────────────

  void _onKeyboardTap() {
    if (_bloc != null) return; // No-op once a flow is running.
    final cubit = context.read<ListeningCubit>();
    if (cubit.state is ListeningTextIdle) {
      cubit.exitTextMode();
      _textFocus.unfocus();
    } else if (cubit.state is ListeningIdle) {
      cubit.enterTextMode();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _textFocus.requestFocus();
      });
    }
  }

  Future<void> _submitText() async {
    final cubit = context.read<ListeningCubit>();
    final text = _textController.text;
    _textFocus.unfocus();
    _textController.clear();
    await cubit.submitText(text);
  }

  // ── Flow → body wiring ──────────────────────────────────────────────────

  bool _hasFlow(FlowState<D> state) =>
      state is FlowActive<D> ||
      state is FlowReadyToConfirm<D> ||
      state is FlowFailed<D> ||
      state is FlowComplete<D>;

  String _contentKey(FlowState<D> state) => switch (state) {
        FlowIdle<D>() => 'idle',
        FlowActive<D>() => 'step-${state.currentStep.id}',
        FlowReadyToConfirm<D>() => 'confirm',
        FlowFailed<D>() => 'failed',
        FlowComplete<D>() => 'complete',
      };

  Widget _flowContent(BuildContext ctx, FlowState<D> state) => switch (state) {
        FlowIdle<D>() => const SizedBox.shrink(),
        FlowActive<D>() => SingleChildScrollView(
            child: StepRegistry.resolve(
              FlowStepContext(
                step: state.currentStep,
                data: state.collectedData,
                config: state.config,
                onSubmit: (payload, {source = InputSource.keyboard}) =>
                    _bloc?.add(StepCompleted(payload, source: source)),
                onBack: () => _bloc?.add(const BackRequested()),
                onSkip: state.currentStep.isOptional
                    ? () => _bloc?.add(const StepSkipped())
                    : null,
              ),
            ),
          ),
        FlowReadyToConfirm<D>() => SingleChildScrollView(
            child: CategoryRegistry.buildConfirmSheet(
              ctx,
              _categoryId!,
              state.finalData,
              () => _bloc?.add(const FlowConfirmed()),
              () {},
            ),
          ),
        FlowFailed<D>() => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Error: ${state.reason}'),
              if (state.isRecoverable)
                TextButton(
                  onPressed: () => _bloc?.startWithData(state.partialData),
                  child: const Text('Retry'),
                ),
              TextButton(
                onPressed: () => _bloc?.add(const FlowReset()),
                child: const Text('Reset'),
              ),
            ],
          ),
        FlowComplete<D>() => const Center(child: Text('Saving…')),
      };

  // ── UI ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return BlocListener<ListeningCubit, ListeningState>(
      listener: (ctx, state) {
        // Petal animation derived from state — the only place that
        // controls _petalController, replacing 5 scattered callsites.
        if (state.petalShouldSpin) {
          if (!_petalController.isAnimating) _petalController.repeat();
        } else {
          _petalController
            ..stop()
            ..value = 0;
        }
        if (state is ListeningError) {
          ScaffoldMessenger.of(ctx).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      child: BlocBuilder<ListeningCubit, ListeningState>(
        builder: (ctx, listeningState) {
          final bloc = _bloc;
          if (bloc == null) {
            return _shell(
              context: ctx,
              listeningState: listeningState,
              hasFlow: false,
              contentBuilder: null,
            );
          }
          return BlocConsumer<FlowBloc<D>, FlowState<D>>(
            bloc: bloc,
            listener: (fctx, state) {
              if (state is FlowComplete<D>) {
                final cb = widget.onComplete;
                if (cb != null) {
                  cb(fctx, state.finalData);
                } else {
                  Navigator.of(fctx).maybePop(state.finalData);
                }
              } else if (state is FlowIdle<D>) {
                Navigator.of(fctx).maybePop();
              }
            },
            builder: (fctx, state) => _shell(
              context: fctx,
              listeningState: listeningState,
              hasFlow: _hasFlow(state),
              contentBuilder: () => KeyedSubtree(
                key: ValueKey(_contentKey(state)),
                child: _flowContent(fctx, state),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _shell({
    required BuildContext context,
    required ListeningState listeningState,
    required bool hasFlow,
    required Widget Function()? contentBuilder,
  }) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final image = Assets.images;
    final locale = context.aiLocale;

    return Scaffold(
      resizeToAvoidBottomInset: listeningState.isTextMode,
      body: Stack(
        children: [
          Positioned.fill(child: image.bgSignIn.image(fit: BoxFit.cover)),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    locale.daisyAI,
                    style: textStyle.heading.cDSBHead36.copyWith(
                      color: color.textColors.textBrand700,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                    child: Divider(
                      height: 1.h,
                      color: color.progressColors.lineGrey400,
                    ),
                  ),
                  _Petal(
                    controller: _petalController,
                    hasFlow: hasFlow,
                    isTextMode: listeningState.isTextMode,
                  ),
                  Expanded(
                    child: _CenterPane(
                      hasFlow: hasFlow,
                      isTextMode: listeningState.isTextMode,
                      contentBuilder: contentBuilder,
                      textController: _textController,
                      textFocus: _textFocus,
                      onSubmitText: _submitText,
                    ),
                  ),
                  _BottomBar(
                    listeningState: listeningState,
                    onKeyboardTap: _onKeyboardTap,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Subwidgets ───────────────────────────────────────────────────────────

class _Petal extends StatelessWidget {
  const _Petal({
    required this.controller,
    required this.hasFlow,
    required this.isTextMode,
  });

  final AnimationController controller;
  final bool hasFlow;
  final bool isTextMode;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
      height: hasFlow ? 120.h : (isTextMode ? 200.h : 350.h),
      alignment: Alignment.center,
      child: RotationTransition(
        turns: controller,
        child: Assets.images.newAiPetal.image(fit: BoxFit.contain),
      ),
    );
  }
}

class _CenterPane extends StatelessWidget {
  const _CenterPane({
    required this.hasFlow,
    required this.isTextMode,
    required this.contentBuilder,
    required this.textController,
    required this.textFocus,
    required this.onSubmitText,
  });

  final bool hasFlow;
  final bool isTextMode;
  final Widget Function()? contentBuilder;
  final TextEditingController textController;
  final FocusNode textFocus;
  final Future<void> Function() onSubmitText;

  @override
  Widget build(BuildContext context) {
    final cb = contentBuilder;
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 280),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      transitionBuilder: (child, anim) => SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0.06, 0),
          end: Offset.zero,
        ).animate(anim),
        child: FadeTransition(opacity: anim, child: child),
      ),
      child: hasFlow && cb != null
          ? cb()
          : (isTextMode
              ? _TextInputArea(
                  key: const ValueKey('text-input'),
                  controller: textController,
                  focus: textFocus,
                  onSubmit: onSubmitText,
                )
              : const _IdlePrompt(key: ValueKey('prompt'))),
    );
  }
}

class _IdlePrompt extends StatelessWidget {
  const _IdlePrompt({super.key});

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    return Align(
      alignment: Alignment.topCenter,
      child: Padding(
        padding: EdgeInsets.only(top: 40.h),
        child: Text(
          context.aiLocale.whatsTheTaskYouWantDaisyAddTask,
          textAlign: TextAlign.center,
          style: textStyle.body.sfRBody26.copyWith(
            fontSize: 24.sp,
            color: color.textColors.textBrand900,
          ),
        ),
      ),
    );
  }
}

class _TextInputArea extends StatelessWidget {
  const _TextInputArea({
    required this.controller,
    required this.focus,
    required this.onSubmit,
    super.key,
  });

  final TextEditingController controller;
  final FocusNode focus;
  final Future<void> Function() onSubmit;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    return Align(
      alignment: Alignment.topCenter,
      child: Padding(
        padding: EdgeInsets.only(top: 40.h),
        child: TextField(
          controller: controller,
          focusNode: focus,
          autofocus: true,
          minLines: 1,
          maxLines: 4,
          textInputAction: TextInputAction.send,
          onSubmitted: (_) => onSubmit(),
          style: textStyle.body.sfRBody26.copyWith(
            fontSize: 18.sp,
            color: color.textColors.textBrand900,
          ),
          decoration: InputDecoration(
            hintText: 'Type your intent…',
            border: const OutlineInputBorder(),
            suffixIcon: IconButton(
              icon: const Icon(Icons.send),
              onPressed: onSubmit,
            ),
          ),
        ),
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.listeningState,
    required this.onKeyboardTap,
  });

  final ListeningState listeningState;
  final VoidCallback onKeyboardTap;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final icon = Assets.icons;
    final cubit = context.read<ListeningCubit>();

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _RoundButton(
          held: listeningState.isHeld,
          onPressDown: cubit.pressDown,
          onPressUp: cubit.pressUp,
          onPressCancel: cubit.pressCancel,
          child: icon.icMic01.svg(
            width: 18.w,
            height: 18.h,
            color: listeningState.isHeld
                ? Colors.white
                : color.button.iconSub600,
          ),
        ),
        _RoundButton(
          held: listeningState.isTextMode,
          onTap: onKeyboardTap,
          child: icon.icKeyboard.svg(
            width: 24.w,
            height: 24.h,
            color: listeningState.isTextMode
                ? Colors.white
                : color.button.iconSub600,
          ),
        ),
      ],
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({
    required this.child,
    this.held = false,
    this.onTap,
    this.onPressDown,
    this.onPressUp,
    this.onPressCancel,
  });

  final Widget child;
  final bool held;
  final VoidCallback? onTap;
  final Future<void> Function()? onPressDown;
  final Future<void> Function()? onPressUp;
  final Future<void> Function()? onPressCancel;

  static const Color _heldColor = Color(0xFF22C55E);
  static const Color _idleColor = Colors.white;

  @override
  Widget build(BuildContext context) {
    final isHoldButton = onPressDown != null;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: isHoldButton ? null : onTap,
      onTapDown: isHoldButton ? (_) => onPressDown?.call() : null,
      onTapUp: isHoldButton ? (_) => onPressUp?.call() : null,
      onTapCancel: isHoldButton ? () => onPressCancel?.call() : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        width: 64.w,
        height: 64.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: held ? _heldColor : _idleColor,
        ),
        alignment: Alignment.center,
        child: Padding(
          padding: EdgeInsets.all(22.w),
          child: child,
        ),
      ),
    );
  }
}
