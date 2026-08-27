import 'dart:async';

import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:flow_engine/flow_engine.dart';
import 'package:flutter/material.dart';
import 'package:network/network.dart';

class InteractionScreen<D extends FlowData> extends StatelessWidget {
  const InteractionScreen({
    required this.limitRouter,
    this.definition,
    this.initialData,
    this.onComplete,
    super.key,
  });

  final FlowDefinition<D>? definition;
  final D? initialData;
  final void Function(BuildContext context, D data)? onComplete;

  /// Куда идти, когда бэк отказал по лимиту ИИ (429).
  final AiLimitRouter limitRouter;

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
        limitRouter: limitRouter,
      ),
    );
  }
}

class _InteractionView<D extends FlowData> extends StatefulWidget {
  const _InteractionView({
    required this.limitRouter,
    this.definition,
    this.initialData,
    this.onComplete,
  });

  final FlowDefinition<D>? definition;
  final D? initialData;
  final void Function(BuildContext context, D data)? onComplete;
  final AiLimitRouter limitRouter;

  @override
  State<_InteractionView<D>> createState() => _InteractionViewState<D>();
}

class _InteractionViewState<D extends FlowData> extends State<_InteractionView<D>> with SingleTickerProviderStateMixin {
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
  StreamSubscription<RateLimitFailure>? _rateLimitSub;

  // Распознанные голосом поля, уже положенные в данные шага, но ещё не
  // «подтверждённые»: прыжок на первый незаполненный шаг делает CTA этого
  // шага, а не сам факт распознавания — пользователь должен успеть увидеть,
  // что поняла Дейзи, и поправить.
  D? _pendingSeed;

  // Растёт на каждый seed, чтобы виджет шага пересоздался и перечитал
  // подставленные значения: ключ контента иначе не меняется (шаг тот же), и
  // initState со свежими данными не отработает.
  int _seedTick = 0;

  // Guards against the FlowComplete listener firing twice and showing two
  // success sheets on top of each other.
  bool _completionHandled = false;

  // То же для шита лимита: один отказ бэка может прилететь сразу с двух
  // сторон (шаг и экран разбирают один транскрипт).
  bool _limitSheetShown = false;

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

    // Разбор отдельного поля упёрся в лимит. Экстракторы по контракту не
    // бросают (шаг остаётся на ручном вводе), поэтому отказ приходит сюда
    // сигналом — иначе он был бы неотличим от «не разобрала».
    _rateLimitSub = GptExtractors.rateLimits.listen(_handleLimitReached);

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
    _rateLimitSub?.cancel();
    _petalController.dispose();
    _textController.dispose();
    _textFocus.dispose();
    _submitController.dispose();
    _bloc?.close();
    super.dispose();
  }

  /// CTA шага. Обычно просто завершает шаг; но если перед этим голос заполнил
  /// сразу несколько полей, именно нажатие подтверждает распознанное — и флоу
  /// перезапускается с этих данных, приземляясь на первый незаполненный шаг.
  /// Так пропуск шагов остаётся осознанным действием пользователя.
  void _onStepSubmit(FlowStep step, Object payload, InputSource source) {
    final bloc = _bloc;
    if (bloc == null) return;

    final seed = _pendingSeed;
    if (seed == null) {
      bloc.add(StepCompleted(payload, source: source));
      return;
    }

    _pendingSeed = null;
    // Поле пользователь мог поправить — накладываем его правку поверх seed'а
    // тем же способом, каким это сделал бы обычный StepCompleted.
    bloc.startWithData(bloc.definition.onStepCompleted(step, seed, payload));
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
        final step = state.currentStep;
        // Opening steps can opt into whole-sentence parsing: one utterance
        // fills several fields, and the flow skips to the first one it didn't
        // cover — но только когда пользователь нажмёт CTA шага, см. _onStepSubmit.
        if (state.config.seedsFromVoiceIntent) {
          final seed = await _seedFromIntent(transcript, state.collectedData);
          if (seed != null && mounted) {
            setState(() {
              _pendingSeed = seed;
              _seedTick++;
            });
            bloc.seedData(seed);
            return;
          }
        }
        final payload = await VoiceStepProcessor.process(
          step: step,
          transcript: transcript,
        );
        if (payload == null || !mounted) return;
        // Transcription is async: a quick-pick tap (e.g. Today) may have
        // advanced the flow while it was in flight. Only apply the voice result
        // if we're still on the same step, so a late transcript never
        // overwrites a value the user already chose by hand.
        final now = bloc.state;
        if (now is FlowActive<D> && now.currentStep.id == step.id) {
          bloc.add(StepCompleted(payload, source: InputSource.voice));
        }
      }
    }
  }

  /// Runs the transcript through the whole-sentence intent extractor and
  /// returns it as this flow's data — but only when the sentence is worth
  /// jumping for. Returns null (so the step handles the transcript itself) if
  /// the extractor failed, classified the sentence into a different category,
  /// or covered nothing at all.
  Future<D?> _seedFromIntent(String transcript, D current) async {
    IntentResult intent;
    try {
      // Пришли с экрана категории — категория уже известна, и угадывать её
      // незачем: экстрактор в этом случае только достаёт поля.
      intent = await _intentExtractor.extract(transcript, expected: _categoryId);
    } on RateLimitFailure catch (e) {
      // Лимит исчерпан: seed'ить нечем, но и молчать нельзя — иначе юзер
      // пройдёт весь флоу руками, не поняв, почему Дейзи оглохла.
      await _handleLimitReached(e);
      return null;
      // Ловим и Error: `jsonDecode(...) as Map` на неожиданной форме ответа
      // бросает TypeError, который мимо `on Exception` улетал в незакрытый
      // future — пользователь молча шёл по всему флоу.
    } catch (e) {
      debugPrint('[FLOW] seed: extractor failed — $e');
      return null;
    }

    final FlowData? parsed = switch (intent) {
      SocialIntent i => i.toFlowData(),
      FinanceIntent i => i.toFlowData(),
      TaskIntent i => i.toFlowData(),
      RelaxIntent i => i.toFlowData(),
      UnrecognizedIntent() => null,
    };

    // A sentence classified into another category can't seed this flow.
    if (parsed is! D) {
      debugPrint(
        '[FLOW] seed: ${intent.runtimeType} does not fit $D — stepping instead',
      );
      return null;
    }

    // Закрыт хотя бы один шаг — перезапускаем флоу с первого незакрытого.
    // На нуле не прыгаем: экстрактор ничего не достал, и пустые данные затёрли
    // бы то, что пользователь уже набрал.
    final covered = current.missingRequiredStepIds.length - parsed.missingRequiredStepIds.length;
    debugPrint(
      '[FLOW] seed: ${intent.runtimeType} covered $covered step(s), '
      'still missing ${parsed.missingRequiredStepIds}',
    );
    return covered >= 1 ? parsed : null;
  }

  /// Единственная реакция на исчерпанный лимит — сюда сходятся все источники:
  /// транскрипция, классификация интента, разбор поля и сабмит.
  ///
  /// Отказался от подписки — уводим с ИИ-экрана обратно туда, откуда пришёл:
  /// без лимита делать здесь нечего, а пустой экран с мёртвым микрофоном
  /// выглядит как поломка.
  Future<void> _handleLimitReached(RateLimitFailure failure) async {
    // Сигналы приходят пачкой (шаг + экран на один и тот же транскрипт), а
    // шит нужен один.
    if (!mounted || _limitSheetShown) return;
    _limitSheetShown = true;

    final wantsUpgrade = await showAiLimitSheet(
      context,
      serverMessage: failure.errorDto?.message,
    );
    if (!mounted) return;

    if (wantsUpgrade) {
      final purchased = await widget.limitRouter.showPaywall(context);
      if (!mounted) return;
      if (purchased) {
        // Лимита больше нет — оставляем на месте, с уже собранными данными.
        _limitSheetShown = false;
        return;
      }
    }

    await Navigator.of(context).maybePop();
  }

  // A single, consistent voice nudge — no raw exceptions, no stacked bars.
  void _showVoiceHint(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _resolveCategoryAndStartFlow(String transcript) async {
    IntentResult intent;
    try {
      intent = await _intentExtractor.extract(transcript);
    } on RateLimitFailure catch (e) {
      // Категорию определить не на что — это не «не расслышала», а отказ по
      // лимиту, и предлагать «попробуйте ещё раз» было бы враньём.
      await _handleLimitReached(e);
      return;
    } catch (e) {
      // Classifier failure (network, bad response) is not the user's problem —
      // nudge them to retry and keep the detail in the logs.
      //
      // Ловим всё, а не `on Exception`: [Failure] наследует Equatable, а не
      // Exception, так что сетевой сбой мимо `on Exception` улетал в
      // незакрытый future и юзер не видел вообще ничего.
      debugPrint('[voice] intent extraction failed: $e');
      _showVoiceHint(unheardMessage);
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
        // Nothing usable was heard (noise, a pet, an off-topic mumble).
        _showVoiceHint(unheardMessage);
      case Unrecognized():
        _showVoiceHint(unheardMessage);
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

  // Tapping the idle prompt opens text entry — this replaces the old keyboard
  // toggle button. Switch to text mode (so the field renders) and focus it so
  // the keyboard comes up in a single tap.
  void _focusTextInput() {
    if (_bloc != null) return; // No-op once a flow is running.
    final cubit = context.read<ListeningCubit>();
    if (cubit.state is ListeningIdle) cubit.enterTextMode();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _textFocus.requestFocus();
    });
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

  // FlowIdle counts as "in a flow" too: once a bloc exists, idle is only ever
  // transient — before `start()` lands, and for the frames between the back
  // that emptied the stack and the pop that follows. Falling back to the
  // listening shell there flashed "What would you like Daisy to help with?"
  // on the way out.
  bool _hasFlow(FlowState<D> state) =>
      state is FlowIdle<D> ||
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
        // _seedTick в ключе: после голосового seed'а шаг тот же, но виджету
        // надо пересоздаться и перечитать подставленные значения.
        FlowActive<D>() => 'step-${state.currentStep.id}-$_seedTick',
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
              onSubmit: (payload, {source = InputSource.keyboard}) => _onStepSubmit(state.currentStep, payload, source),
              onBack: () {
                // Ушли назад — распознанное перестаёт быть «тем, что сейчас на
                // экране», и подтверждать его на другом шаге нечего.
                _pendingSeed = null;
                _bloc?.add(const BackRequested());
              },
              onSkip: state.currentStep.isOptional ? () => _bloc?.add(const StepSkipped()) : null,
              voiceTranscripts: ctx.read<ListeningCubit>().transcripts,
            ),
          ),
        // Review content only — the commit action is the shell's shared confirm
        // button in the bottom bar (see `_shell` → onConfirmFlow), matching how
        // steps confirm, so the sheet never draws its own CTA.
        FlowReadyToConfirm<D>() => CategoryRegistry.buildConfirmSheet(
            ctx,
            _categoryId!,
            state.finalData,
            // Tapping a field → jump back to just that step to fix it, then
            // return to the confirm screen.
            (step) => _bloc?.add(EditRequested(step)),
          ),
        FlowSubmitting<D>() => const Padding(
            padding: EdgeInsets.symmetric(vertical: 32),
            child: Center(child: CircularProgressIndicator()),
          ),
        // Branded, localized error state. Retry maps to resubmit for submission
        // failures, or restart-from-data for recoverable step failures.
        FlowFailed<D>() => FailureView(
            failure: state.failure ?? _failureFromReason(state.reason),
            onRetry: state.recoveryStep == null
                ? () => _bloc?.add(FlowResubmissionRequested(state.partialData))
                : state.isRecoverable
                    ? () => _bloc?.startWithData(state.partialData)
                    : null,
            onReset: () => _bloc?.add(const FlowReset()),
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
          _showVoiceHint(state.message);
        } else if (state is ListeningLimitReached) {
          _handleLimitReached(state.failure);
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
              onConfirmFlow: null,
            );
          }
          return BlocConsumer<FlowBloc<D>, FlowState<D>>(
            bloc: bloc,
            listenWhen: (prev, curr) => prev.runtimeType != curr.runtimeType,
            listener: (fctx, state) {
              if (state is FlowComplete<D>) {
                if (_completionHandled) return;
                _completionHandled = true;
                _onFlowComplete(fctx, state.finalData);
              } else if (state is FlowFailed<D> && state.failure is RateLimitFailure) {
                // Отказ по лимиту — не ошибка сабмита: показываем предложение
                // подписки вместо FailureView с кнопкой «Повторить», которая
                // упёрлась бы в тот же 429.
                _handleLimitReached(state.failure! as RateLimitFailure);
              } else if (state is FlowIdle<D>) {
                Navigator.of(fctx).maybePop();
              }
              // Submission failures are rendered inline by FailureView (with its
              // own retry/reset) — no separate snackbar needed.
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
                // At the confirm screen the shared bottom-bar check commits the
                // flow — the confirm sheet no longer draws its own button.
                onConfirmFlow: state is FlowReadyToConfirm<D> ? () => _bloc?.add(const FlowConfirmed()) : null,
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
    required VoidCallback? onConfirmFlow,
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
    final centerPaneBottomPadding = raiseBottomBar ? keyboardInset + _kBottomBarHeight : _kBottomBarHeight;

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
        onPromptTap: _focusTextInput,
      ),
    );

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: GestureDetector(
        behavior: HitTestBehavior.translucent,
        // Tap anywhere outside an interactive widget dismisses the keyboard, and
        // abandoning an empty field returns to the idle prompt.
        onTap: () {
          FocusManager.instance.primaryFocus?.unfocus();
          final cubit = context.read<ListeningCubit>();
          if (cubit.state is ListeningTextIdle && _textController.text.trim().isEmpty) {
            cubit.exitTextMode();
          }
        },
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
                                crossAxisAlignment: CrossAxisAlignment.stretch,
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
                                      duration: const Duration(milliseconds: 280),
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
              bottom: raiseBottomBar ? keyboardInset : MediaQuery.paddingOf(context).bottom,
              child: SizedBox(
                height: _kBottomBarHeight,
                child: _BottomBar(
                  listeningState: listeningState,
                  textController: _textController,
                  onSubmit: _submitText,
                  hasFlow: hasFlow,
                  submitController: _submitController,
                  onConfirmFlow: onConfirmFlow,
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
    required this.onPromptTap,
  });

  final bool hasFlow;
  final bool isTextMode;
  final Widget Function()? contentBuilder;
  final TextEditingController textController;
  final FocusNode textFocus;
  final Future<void> Function() onSubmitText;
  final VoidCallback onPromptTap;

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
            : _IdlePrompt(key: const ValueKey('prompt'), onTap: onPromptTap));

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

/// Idle prompt. Tapping anywhere on it opens text entry — the field and
/// keyboard come up in one tap, replacing the old keyboard toggle button.
class _IdlePrompt extends StatelessWidget {
  const _IdlePrompt({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 40.h),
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
    required this.textController,
    required this.onSubmit,
    required this.hasFlow,
    required this.submitController,
    required this.onConfirmFlow,
  });

  final ListeningState listeningState;
  final TextEditingController textController;

  /// Non-null only on the confirm screen: the shared centre check commits the
  /// flow (dispatches FlowConfirmed) instead of a per-sheet button.
  final VoidCallback? onConfirmFlow;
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
        // Balances the mic so the centre stays centred. (The keyboard toggle
        // used to live on the right — text entry is now opened by tapping the
        // prompt, and the mic took that thumb-side slot.)
        SizedBox(width: 64.w),
        // Centre slot: a confirm button once there's something to submit (the
        // active step's value, or typed text), otherwise the status label.
        Expanded(child: Center(child: _buildCentre(context))),
        // Hold-to-talk mic (right).
        RoundButton(
          held: listeningState.isHeld,
          onPressDown: cubit.pressDown,
          onPressUp: cubit.pressUp,
          onPressCancel: cubit.pressCancel,
          child: icon.icMic01.svg(
            width: 18.w,
            height: 18.h,
            color: listeningState.isHeld ? Colors.white : color.button.iconSub600,
          ),
        ),
      ],
    );
  }

  Widget _buildCentre(BuildContext context) {
    // Confirm screen: the check always commits the reviewed flow.
    final confirmFlow = onConfirmFlow;
    if (confirmFlow != null) {
      return _confirmButton(context, confirmFlow);
    }
    if (hasFlow) {
      return ListenableBuilder(
        listenable: submitController,
        builder: (context, _) =>
            submitController.canSubmit ? _confirmButton(context, submitController.submit) : _statusLabel(context),
      );
    }
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: textController,
      builder: (context, value, _) {
        final canSubmit = listeningState.isTextMode && value.text.trim().isNotEmpty;
        return canSubmit ? _confirmButton(context, () => onSubmit()) : _statusLabel(context);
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
