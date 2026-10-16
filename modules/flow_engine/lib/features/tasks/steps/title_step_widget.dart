import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/tasks/task_flow_data.dart';
import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/step_registry.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

// Title input for the tasks flow. Two parallel entry points:
//   - Voice: the global mic button records → Whisper transcribes → the
//     transcript arrives via `ctx.voiceTranscripts`. The field fills with a
//     typewriter animation so the user can see (and edit) what was heard.
//   - Keyboard: the user taps the field and types directly. Submitting via
//     the IME "done" action or the Add Task button dispatches the title.
//
// The Add Task CTA only appears once the field has non-empty content. The
// button label is sourced from `ctx.config.ctaLabel` so the flow definition
// owns the wording (currently "Add Task" for TitleStep).
class TitleStepWidget extends StatefulWidget {
  const TitleStepWidget({required this.ctx, super.key});

  final FlowStepContext ctx;

  @override
  State<TitleStepWidget> createState() => _TitleStepWidgetState();
}

class _TitleStepWidgetState extends State<TitleStepWidget> with StepSubmitBinding<TitleStepWidget> {
  late final TextEditingController _controller;
  late final FocusNode _focus;
  StreamSubscription<String>? _transcriptSub;
  Timer? _typewriter;

  @override
  FlowStepContext get stepContext => widget.ctx;

  @override
  /// Не подтверждаем, пока голос посимвольно допечатывает заголовок: иначе
  /// галка загорается после первой буквы, и тап в этот момент отправляет
  /// обрывок фразы.
  bool get canStepSubmit => !_isTyping && _meetsWordCount(_controller.text);

  bool get _isTyping => _typewriter?.isActive ?? false;

  @override
  void submitStep() => _submit();

  @override
  void initState() {
    super.initState();
    _focus = FocusNode()..addListener(_handleFocusChange);

    final data = widget.ctx.data;
    // Seed from the flow's own data (tasks) or, for reused flows, from a
    // `currentTitle` extra supplied by the definition.
    final seeded = (data is TaskData ? data.title : null) ?? widget.ctx.config.extras['currentTitle'] as String?;
    _controller = TextEditingController(text: seeded ?? '')..addListener(syncStepSubmit);

    _transcriptSub = widget.ctx.voiceTranscripts?.listen(_handleTranscript);
    initStepSubmit();
  }

  /// Подхватывает значение, доехавшее до состояния флоу уже после initState.
  ///
  /// На голосовом seed'е хост меняет ключ контента и пересоздаёт этот State
  /// синхронно, а `seedData` до блока доходит следующим кадром — поэтому
  /// initState успевает прочитать ещё пустые данные, поле остаётся пустым, и
  /// кнопка подтверждения не загорается. Берём значение только когда поле
  /// пустое: ручной ввод и анимацию набора не трогаем.
  @override
  void didUpdateWidget(TitleStepWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_controller.text.isNotEmpty) return;
    if (_focus.hasFocus || (_typewriter?.isActive ?? false)) return;

    final data = widget.ctx.data;
    final seeded = (data is TaskData ? data.title : null) ?? widget.ctx.config.extras['currentTitle'] as String?;
    if (seeded == null || seeded.isEmpty) return;

    // Слушатель контроллера сам дёрнет syncStepSubmit.
    _controller.text = seeded;
  }

  @override
  void dispose() {
    disposeStepSubmit();
    _transcriptSub?.cancel();
    _typewriter?.cancel();
    _focus
      ..removeListener(_handleFocusChange)
      ..dispose();
    _controller.dispose();
    super.dispose();
  }

  void _handleFocusChange() {
    // User tapped in to edit while a typewriter pass was running — bail
    // out of the animation and leave the partial text for them to continue.
    if (_focus.hasFocus && (_typewriter?.isActive ?? false)) {
      _typewriter?.cancel();
    }
  }

  void _handleTranscript(String transcript) {
    if (!mounted) return;
    _typewriter?.cancel();
    _controller.text = '';
    final chars = transcript.characters.toList();
    var i = 0;
    _typewriter = Timer.periodic(const Duration(milliseconds: 28), (t) {
      if (!mounted || i >= chars.length) {
        t.cancel();
        if (mounted) syncStepSubmit();
        return;
      }
      _controller
        ..text = _controller.text + chars[i]
        ..selection = TextSelection.collapsed(offset: _controller.text.length);
      i++;
    });
  }

  // Gates both the CTA and IME-submit so the same rule applies regardless of
  // how the user tries to submit. Defaults to one word: tasks used to demand
  // three, so "Laundry" or "Позвонить маме" could never be confirmed and the
  // tick seemed to appear at random. Meet-ups and relax had already relaxed it
  // to 1; a flow that really needs more can still raise it via `minWords`.
  int get _minWordCount => (widget.ctx.config.extras['minWords'] as int?) ?? 1;

  bool _meetsWordCount(String text) =>
      text.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty).length >= _minWordCount;

  // Shrinks the title font as it grows so a long (often voice-dictated) title
  // stays fully visible instead of overflowing a fixed line cap and scrolling
  // out of sight. Short titles keep the big, punchy heading size.
  double _titleFontSize(String text) {
    final length = text.trim().characters.length;
    if (length <= 28) return 32.sp;
    if (length <= 55) return 26.sp;
    if (length <= 90) return 22.sp;
    if (length <= 140) return 19.sp;
    return 17.sp;
  }

  void _submit() {
    final text = _controller.text.trim();
    if (_isTyping || !_meetsWordCount(text)) return;
    _focus.unfocus();
    widget.ctx.onSubmit(text, source: InputSource.keyboard);
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final data = widget.ctx.data;
    // The previously-picked date, shown as a chip. Tasks read it off TaskData;
    // reused flows pass it via the `selectedDate` extra.
    final selectedDate =
        (widget.ctx.config.extras['selectedDate'] as DateTime?) ?? (data is TaskData ? data.dueDate : null);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          widget.ctx.config.question,
          style: textStyle.body.sfRBody26.copyWith(
            fontSize: 22.sp,
            color: color.textColors.textBrand900,
          ),
        ),
        SizedBox(height: 24.h),
        // Rebuilds on every edit so the font size tracks the current length —
        // the title shrinks to stay fully visible rather than clipping.
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: _controller,
          builder: (context, value, _) {
            return TextField(
              controller: _controller,
              focusNode: _focus,
              minLines: 1,
              // Grow to fit all content — no fixed line cap, so a long title is
              // never clipped/hidden behind an internal scroll. The shell's
              // pane scrolls if it still exceeds the available height.
              maxLines: null,
              keyboardType: TextInputType.multiline,
              textCapitalization: TextCapitalization.sentences,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _submit(),
              style: textStyle.heading.cDSBHead36.copyWith(
                fontSize: _titleFontSize(value.text),
                color: color.textColors.textBrand900,
              ),
              decoration: InputDecoration(
                hintText: 'Add your Task',
                hintStyle: textStyle.heading.cDSBHead36.copyWith(
                  fontSize: _titleFontSize(''),
                  color: color.textColors.textBlack.withValues(alpha: 0.2),
                ),
                isCollapsed: true,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
              ),
            );
          },
        ),
        SizedBox(height: 24.h),
        if (selectedDate != null)
          Center(
            child: _DueDateChip(
              date: selectedDate,
              // Tap the chip to step back to the date selection.
              onEdit: widget.ctx.onBack,
            ),
          ),
        // Submit is the host's shared confirm button (bottom bar), gated by the
        // same word count via [StepSubmitBinding] — no in-step CTA.
      ],
    );
  }
}

class _DueDateChip extends StatelessWidget {
  const _DueDateChip({required this.date, required this.onEdit});

  final DateTime date;

  /// Tapping the chip steps back to the date selection to re-pick it.
  final VoidCallback onEdit;

  String _formatted() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final normalized = DateTime(date.year, date.month, date.day);
    final diff = normalized.difference(today).inDays;
    final suffix = switch (diff) {
      0 => 'Today',
      1 => 'Tomorrow',
      -1 => 'Yesterday',
      _ => DateFormat('EEE').format(normalized),
    };
    return '${DateFormat('d MMM').format(normalized)}, $suffix';
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;

    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onEdit,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: color.bgColors.bgWhite,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: color.button.bgGrey200),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 28.w,
                height: 28.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: color.textColors.textBrand700.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Icon(
                  Icons.calendar_today_outlined,
                  size: 14.r,
                  color: color.textColors.textBrand700,
                ),
              ),
              SizedBox(width: 10.w),
              Text(
                _formatted(),
                style: textStyle.body.cDMBody14.copyWith(
                  color: color.textColors.textBlack,
                ),
              ),
              SizedBox(width: 8.w),
              // Hints the chip is editable — tapping it re-opens date selection.
              Padding(
                padding: EdgeInsets.all(4.r),
                child: Icon(
                  Icons.edit_outlined,
                  size: 16.r,
                  color: color.textColors.textBlack,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
