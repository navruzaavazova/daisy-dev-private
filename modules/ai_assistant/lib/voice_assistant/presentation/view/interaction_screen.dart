import 'dart:async';

import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:flow_engine/flow_engine.dart';
import 'package:flutter/material.dart';
import 'package:network/network.dart';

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

  // Shared confirm button for the active flow step: steps bind their submit
  // state here instead of drawing their own CTA, and the bottom bar's centre
  // confirm drives it.
  final StepSubmitController _submitController = StepSubmitController();

  StreamSubscription<String>? _transcriptSub;

  // Guards against the FlowComplete listener firing twice and showing two
  // success sheets on top of each other.
  bool _completionHandled = false;

  // Where a horizontal drag began, so a left-edge → rightward fling can stand
  // in for the platform swipe-back (unavailable on this CustomRoute).
  double _backSwipeStartX = 0;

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
    _submitController.dispose();
    _bloc?.close();
    super.dispose();
  }

  // ── Transcript handler (one-shot signal from ListeningCubit) ────────────

  Future<void> _handleTranscript(String transcript) async {
    if (!mounted) return;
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

  // Screen-level back, shared by the back button and the swipe gesture. While a
  // flow is active it steps backwards (and the FlowIdle listener pops the screen
  // once we're back past the first step); otherwise it just leaves the screen.
  void _handleBack() {
    final bloc = _bloc;
    if (bloc != null && bloc.state is FlowActive<D>) {
      bloc.add(const BackRequested());
    } else {
      Navigator.of(context).maybePop();
    }
  }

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

  // Shows the success sheet (if the category registered one), then hands off
  // to the route caller (either the explicit onComplete callback or a
  // maybePop). Awaiting the sheet defers the pop until the user dismisses it,
  // so the modal stays the visible surface while the InteractionScreen is
  // still mounted underneath. Categories without a registered sheet just pop
  // immediately — host stays category-agnostic.
  Future<void> _onFlowComplete(BuildContext context, D data) async {
    final categoryId = _categoryId;
    if (categoryId != null) {
      final sheet = CategoryRegistry.buildSuccessSheet(
        context,
        categoryId,
        data,
      );
      if (sheet != null) {
        await showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          backgroundColor: context.themes.colors.bgColors.bgWhite,
          builder: (_) => sheet,
        );
        if (!context.mounted) return;
      }
    }
    final cb = widget.onComplete;
    if (cb != null) {
      cb(context, data);
    } else {
      Navigator.of(context).maybePop(data);
    }
  }

  // FlowFailed exposes `reason` as a plain String (the bloc uses
  // `e.toString()` at the throw site). Wrap into a typed Failure so the
  // shared `showFailureSnackBar` extension can format it consistently.
  Failure _failureFromReason(String reason) => CustomFailure(title: reason);

  // ── Flow → body wiring ──────────────────────────────────────────────────

  bool _hasFlow(FlowState<D> state) =>
      state is FlowActive<D> ||
      state is FlowReadyToConfirm<D> ||
      state is FlowSubmitting<D> ||
      state is FlowFailed<D> ||
      state is FlowComplete<D>;

  /// Steps may opt into hiding the petal entirely via [StepConfig.hidesPetal].
  /// Confirm-sheets are tall lists by nature, so they get the same treatment.
  /// Submitting reuses that — the spinner replaces the step content, no need
  /// to keep the petal animating on top.
  bool _hidesPetal(FlowState<D> state) => switch (state) {
        FlowActive<D>() => state.config.hidesPetal,
        FlowReadyToConfirm<D>() => true,
        FlowSubmitting<D>() => true,
        _ => false,
      };

  String _contentKey(FlowState<D> state) => switch (state) {
        FlowIdle<D>() => 'idle',
        FlowActive<D>() => 'step-${state.currentStep.id}',
        FlowReadyToConfirm<D>() => 'confirm',
        FlowSubmitting<D>() => 'submitting',
        FlowFailed<D>() => 'failed',
        FlowComplete<D>() => 'complete',
      };

  Widget _flowContent(BuildContext ctx, FlowState<D> state) => switch (state) {
        FlowIdle<D>() => const SizedBox.shrink(),
        FlowActive<D>() => StepRegistry.resolve(
            FlowStepContext(
              step: state.currentStep,
              data: state.collectedData,
              config: state.config,
              submitController: _submitController,
              onSubmit: (payload, {source = InputSource.keyboard}) =>
                  _bloc?.add(StepCompleted(payload, source: source)),
              onBack: () => _bloc?.add(const BackRequested()),
              onSkip: state.currentStep.isOptional
                  ? () => _bloc?.add(const StepSkipped())
                  : null,
              voiceTranscripts: ctx.read<ListeningCubit>().transcripts,
            ),
          ),
        FlowReadyToConfirm<D>() => CategoryRegistry.buildConfirmSheet(
            ctx,
            _categoryId!,
            state.finalData,
            () => _bloc?.add(const FlowConfirmed()),
            () {},
          ),
        FlowSubmitting<D>() => const Padding(
            padding: EdgeInsets.symmetric(vertical: 32),
            child: Center(child: CircularProgressIndicator()),
          ),
        FlowFailed<D>() => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Error: ${state.reason}'),
              // Submission failures get a one-tap resubmit. Step-level
              // failures still get the "retry from scratch" affordance below.
              if (state.recoveryStep == null)
                TextButton(
                  onPressed: () => _bloc
                      ?.add(FlowResubmissionRequested(state.partialData)),
                  child: const Text('Retry'),
                )
              else if (state.isRecoverable)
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
        FlowComplete<D>() => const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Text('Saving…', textAlign: TextAlign.center),
          ),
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
              hidesPetal: false,
              contentBuilder: null,
            );
          }
          return BlocConsumer<FlowBloc<D>, FlowState<D>>(
            bloc: bloc,
            listenWhen: (prev, curr) =>
                prev.runtimeType != curr.runtimeType ||
                curr is FlowFailed<D>,
            listener: (fctx, state) {
              if (state is FlowComplete<D>) {
                if (_completionHandled) return;
                _completionHandled = true;
                _onFlowComplete(fctx, state.finalData);
              } else if (state is FlowIdle<D>) {
                Navigator.of(fctx).maybePop();
              } else if (state is FlowFailed<D> &&
                  state.recoveryStep == null) {
                // recoveryStep == null is how FlowBloc._finalize marks
                // submission failures (vs step-level validation). Surface
                // them with a one-tap resubmit — the in-pane error view
                // still hosts the canonical retry/reset buttons.
                final failure = _failureFromReason(state.reason);
                fctx.showFailureSnackBar(
                  failure,
                  action: SnackBarAction(
                    label: 'Retry',
                    onPressed: () => bloc
                        .add(FlowResubmissionRequested(state.partialData)),
                  ),
                );
              }
            },
            builder: (fctx, state) {
              // Stamp the on-screen step so the shared confirm only reflects it
              // (and not a binding lingering from the step we just left).
              _submitController.setActiveStep(
                state is FlowActive<D> ? state.currentStep.id : null,
              );
              return _shell(
                context: fctx,
                listeningState: listeningState,
                hasFlow: _hasFlow(state),
                hidesPetal: _hidesPetal(state),
                contentBuilder: () => KeyedSubtree(
                  key: ValueKey(_contentKey(state)),
                  child: _flowContent(fctx, state),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _shell({
    required BuildContext context,
    required ListeningState listeningState,
    required bool hasFlow,
    required bool hidesPetal,
    required Widget Function()? contentBuilder,
  }) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final image = Assets.images;
    final locale = context.aiLocale;

    final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;
    // The keyboard lifts the _BottomBar above itself so its centre confirm
    // button stays reachable while typing — in the listening shell and inside a
    // flow step alike (steps no longer draw their own CTA, so there's nothing
    // to steal space from).
    final raiseBottomBar = keyboardInset > 0;
    // Reserve room so the pane never sits under the bar: above keyboard + bar
    // when raised, else just the bar.
    final centerPaneBottomPadding =
        raiseBottomBar ? keyboardInset + _kBottomBarHeight : _kBottomBarHeight;

    final centerPane = AnimatedPadding(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
      padding: EdgeInsets.only(bottom: centerPaneBottomPadding),
      child: _CenterPane(
        hasFlow: hasFlow,
        isTextMode: listeningState.isTextMode,
        contentBuilder: contentBuilder,
        textController: _textController,
        textFocus: _textFocus,
        onSubmitText: _submitText,
      ),
    );

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: GestureDetector(
        behavior: HitTestBehavior.translucent,
        // Tap anywhere outside an interactive widget dismisses the keyboard.
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        // Left-edge → rightward fling stands in for the platform swipe-back.
        onHorizontalDragStart: (d) => _backSwipeStartX = d.globalPosition.dx,
        onHorizontalDragEnd: (d) {
          if (_backSwipeStartX <= 36.w && (d.primaryVelocity ?? 0) > 250) {
            _handleBack();
          }
        },
        child: Stack(
          children: [
            Positioned.fill(child: image.bgSignIn.image(fit: BoxFit.cover)),
            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 30.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 8.h),
                      child: Row(
                        children: [
                          _TopBackButton(onTap: _handleBack),
                          SizedBox(width: 14.w),
                          Flexible(
                            child: Text(
                              locale.daisyAI,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: textStyle.heading.cDSBHead36.copyWith(
                                color: color.textColors.textBrand700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                      child: Divider(
                        height: 1.h,
                        color: color.progressColors.lineGrey400,
                      ),
                    ),
                    // Bottom-up layout: the step pane claims its intrinsic
                    // height first; the petal absorbs whatever vertical
                    // space is left above. The pane is capped at the slot's
                    // own height (via LayoutBuilder) so a very tall step
                    // scrolls internally instead of overflowing the column.
                    // When [hidesPetal] is true the petal is removed and
                    // the pane gets the full surface.
                    //
                    // The pane is wrapped in [AnimatedSize] (bottom-anchored)
                    // so that when one step's intrinsic height differs from
                    // the previous, the height delta tweens instead of
                    // snapping. The petal lives in [Expanded], so its own
                    // height is dictated by the column — animating the petal
                    // directly would be a no-op. Tweening the pane lets the
                    // petal recompute smoothly each frame as the boundary
                    // between them slides.
                    Expanded(
                      child: hidesPetal
                          ? centerPane
                          : LayoutBuilder(
                              builder: (ctx, slot) => Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.stretch,
                                children: [
                                  Expanded(
                                    child: ClipRect(
                                      child: _Petal(
                                        controller: _petalController,
                                      ),
                                    ),
                                  ),
                                  ConstrainedBox(
                                    constraints: BoxConstraints(
                                      maxHeight: slot.maxHeight,
                                    ),
                                    child: AnimatedSize(
                                      duration:
                                          const Duration(milliseconds: 280),
                                      curve: Curves.easeOutCubic,
                                      alignment: Alignment.bottomCenter,
                                      child: centerPane,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                    ),
                  ],
                ),
              ),
            ),
            // _BottomBar is pinned to the SafeArea bottom and intentionally
            // left to be covered by the keyboard when it appears — moving it
            // up would steal space from the step's CTA.
            Positioned(
              left: 30.w,
              right: 30.w,
              bottom: raiseBottomBar
                  ? keyboardInset
                  : MediaQuery.paddingOf(context).bottom,
              child: SizedBox(
                height: _kBottomBarHeight,
                child: _BottomBar(
                  listeningState: listeningState,
                  onKeyboardTap: _onKeyboardTap,
                  textController: _textController,
                  onSubmit: _submitText,
                  hasFlow: hasFlow,
                  submitController: _submitController,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Height of the round-button row in [_BottomBar] — kept as a constant so the
// shell can reserve matching space above it.
const double _kBottomBarHeight = 64;

// ── Subwidgets ───────────────────────────────────────────────────────────

/// Circular back affordance at the top-left of the assistant shell — matches the
/// app's [MainTopBar] back button. Pairs with the swipe-back gesture.
class _TopBackButton extends StatelessWidget {
  const _TopBackButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: 44.w,
        height: 44.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color.button.bgSub,
          border: Border.all(color: color.button.bgSecondary),
        ),
        alignment: Alignment.center,
        child: Assets.icons.arrowLeft.svg(width: 16.w, height: 16.h),
      ),
    );
  }
}

class _Petal extends StatelessWidget {
  const _Petal({required this.controller});

  final AnimationController controller;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: RotationTransition(
        turns: controller,
        child: FittedBox(
          fit: BoxFit.contain,
          child: Assets.images.newAiPetal.image(),
        ),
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
    final child = hasFlow && cb != null
        ? cb()
        : (isTextMode
            ? _PromptWithInput(
                key: const ValueKey('text-input'),
                controller: textController,
                focus: textFocus,
                onSubmit: onSubmitText,
              )
            : const _IdlePrompt(key: ValueKey('prompt')));

    // The shell positions this pane at the bottom of the column via
    // Flexible(loose); the scroll view here only handles overflow when a
    // step is taller than the space left after the petal collapses.
    return SingleChildScrollView(
      child: AnimatedSwitcher(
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
        child: child,
      ),
    );
  }
}

class _IdlePrompt extends StatelessWidget {
  const _IdlePrompt({super.key});

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 40.h),
      child: Text(
        context.aiLocale.whatsTheTaskYouWantDaisyAddTask,
        textAlign: TextAlign.center,
        style: textStyle.body.sfRBody26.copyWith(
          fontSize: 24.sp,
          color: color.textColors.textBrand900,
        ),
      ),
    );
  }
}

/// Text-entry variant of the idle state: the prompt stays visible (raised) over
/// a clean, borderless field. Submitting (the bottom bar's confirm button, or
/// the keyboard's send key) routes the text the same as a spoken intent.
class _PromptWithInput extends StatelessWidget {
  const _PromptWithInput({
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
    return Padding(
      padding: EdgeInsets.only(top: 40.h, bottom: 24.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            context.aiLocale.whatsTheTaskYouWantDaisyAddTask,
            textAlign: TextAlign.center,
            style: textStyle.body.sfRBody26.copyWith(
              fontSize: 24.sp,
              color: color.textColors.textBrand900,
            ),
          ),
          SizedBox(height: 20.h),
          TextField(
            controller: controller,
            focusNode: focus,
            autofocus: true,
            // Left-aligned so the cursor sits at the start of the field (a
            // centred empty field parks the caret in the middle). Matches the
            // title step's text entry.
            textAlign: TextAlign.start,
            minLines: 1,
            maxLines: 4,
            cursorColor: color.textColors.textBrand700,
            textInputAction: TextInputAction.send,
            onSubmitted: (_) => onSubmit(),
            // Same entered-text style as the work-task title step
            // (TitleStepWidget) so typed input looks consistent across flows.
            style: textStyle.heading.cDSBHead36.copyWith(
              color: color.textColors.textBrand900,
            ),
            decoration: InputDecoration(
              isCollapsed: true,
              contentPadding: EdgeInsets.symmetric(vertical: 10.h),
              border: InputBorder.none,
              hintText: context.aiLocale.typeHere,
              hintStyle: textStyle.heading.cDSBHead36.copyWith(
                color: color.textColors.textBlack.withValues(alpha: 0.2),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.listeningState,
    required this.onKeyboardTap,
    required this.textController,
    required this.onSubmit,
    required this.hasFlow,
    required this.submitController,
  });

  final ListeningState listeningState;
  final VoidCallback onKeyboardTap;
  final TextEditingController textController;
  final Future<void> Function() onSubmit;

  /// Whether a flow step is on screen. When true the centre confirm is driven
  /// by [submitController] (the step's submit); otherwise by the text field.
  final bool hasFlow;
  final StepSubmitController submitController;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final icon = Assets.icons;
    final cubit = context.read<ListeningCubit>();

    return Row(
      children: [
        // Hold-to-talk mic (left).
        RoundButton(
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
        // Centre slot: a confirm button once there's something to submit (the
        // active step's value, or typed text), otherwise the status label.
        Expanded(child: Center(child: _buildCentre(context))),
        // Keyboard toggle (right).
        RoundButton(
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

  Widget _buildCentre(BuildContext context) {
    if (hasFlow) {
      return ListenableBuilder(
        listenable: submitController,
        builder: (context, _) => submitController.canSubmit
            ? _confirmButton(context, submitController.submit)
            : _statusLabel(context),
      );
    }
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: textController,
      builder: (context, value, _) {
        final canSubmit =
            listeningState.isTextMode && value.text.trim().isNotEmpty;
        return canSubmit
            ? _confirmButton(context, () => onSubmit())
            : _statusLabel(context);
      },
    );
  }

  Widget _confirmButton(BuildContext context, VoidCallback onTap) => RoundButton(
        held: false,
        onTap: onTap,
        child: Assets.icons.workCheckDouble.svg(
          width: 22.w,
          height: 22.h,
        ),
      );

  Widget _statusLabel(BuildContext context) {
    final label = listeningState.statusLabel;
    if (label.isEmpty) return const SizedBox.shrink();
    final colors = context.themes.colors;
    return Text(
      label,
      style: context.themes.textStyles.body.sfRBody26.copyWith(
        fontSize: 16.sp,
        color: colors.textColors.textStaticBlack,
      ),
    );
  }
}

