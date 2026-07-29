import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/relax/relax_flow_data.dart';
import 'package:flow_engine/features/relax/steps/relax_time_field.dart';
import 'package:flow_engine/features/relax/subcategories/subcategories.dart';
import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/step_registry.dart';
import 'package:flutter/material.dart';

/// Final step of the relax flow, doubling as its summary: the title collected
/// earlier is the headline, the leisure sub-categories (fetched from
/// `GET /api/v1/sub-categories/`) are chips, and the From/To pair stays
/// editable. "Add Activity" commits everything at once, which is what
/// finalizes the flow and triggers the submitter.
///
/// The chip selection is held in widget state rather than pushed into
/// [RelaxData] on tap: writing it eagerly would flip `isComplete` and submit
/// the flow mid-edit, and `copyWith`'s `?? this.x` idiom would make the choice
/// unchangeable afterwards.
class RelaxSummaryStepWidget extends StatefulWidget {
  const RelaxSummaryStepWidget({required this.ctx, super.key});

  final FlowStepContext ctx;

  @override
  State<RelaxSummaryStepWidget> createState() => _RelaxSummaryStepWidgetState();
}

class _RelaxSummaryStepWidgetState extends State<RelaxSummaryStepWidget> {
  late final RelaxSubcategoriesCubit _cubit;
  late final TextEditingController _titleController;
  StreamSubscription<String>? _transcriptSub;

  RelaxSubcategory? _selected;
  TimeOfDay? _from;
  TimeOfDay? _to;

  @override
  void initState() {
    super.initState();
    final data = widget.ctx.data;
    if (data is RelaxData) {
      _from = data.timeFrom;
      _to = data.timeTo;
    }
    // Editable here: what voice heard on the first step is often close but not
    // exact, and this is the last screen before the activity is created.
    _titleController = TextEditingController(
      text: (data is RelaxData ? data.title : null) ?? widget.ctx.config.question,
    )..addListener(_onTitleChanged);
    _cubit = RelaxSubcategoriesCubit(
      getSubcategories: GetIt.I<GetRelaxSubcategoriesUseCase>(),
    )..load();
    _transcriptSub = widget.ctx.voiceTranscripts?.listen(_handleTranscript);
  }

  @override
  void dispose() {
    _transcriptSub?.cancel();
    _titleController
      ..removeListener(_onTitleChanged)
      ..dispose();
    _cubit.close();
    super.dispose();
  }

  // Keeps the CTA's enabled state in sync with the name field.
  void _onTitleChanged() {
    if (mounted) setState(() {});
  }

  // Voice path. A sentence naming one of the chips selects it (exact name
  // first, then a loose contains-match); anything else is taken as a correction
  // of the activity name. Either way it never submits — "Add Activity" stays
  // the user's commit.
  void _handleTranscript(String transcript) {
    if (!mounted) return;
    final spoken = transcript.trim();
    if (spoken.isEmpty) return;
    final q = spoken.toLowerCase();
    final options = _cubit.state.subcategories;

    RelaxSubcategory? match;
    for (final s in options) {
      if (s.name.toLowerCase() == q) {
        match = s;
        break;
      }
    }
    if (match == null) {
      for (final s in options) {
        final name = s.name.toLowerCase();
        if (q.contains(name) || name.contains(q)) {
          match = s;
          break;
        }
      }
    }
    if (match != null) {
      setState(() => _selected = match);
      return;
    }
    _titleController.text = spoken;
  }

  Future<void> _pick({required bool isFrom}) async {
    final picked = await showTimeSheet(
      context,
      initialTime: isFrom ? _from : _to,
      title: isFrom ? 'From' : 'To',
    );
    if (picked == null) return;
    setState(() {
      if (isFrom) {
        _from = picked;
      } else {
        _to = picked;
      }
    });
  }

  bool get _canSubmit {
    final from = _from;
    final to = _to;
    return _selected != null &&
        _titleController.text.trim().isNotEmpty &&
        from != null &&
        to != null &&
        _minutes(from) < _minutes(to);
  }

  int _minutes(TimeOfDay t) => t.hour * 60 + t.minute;

  void _submit() {
    if (!_canSubmit) return;
    FocusScope.of(context).unfocus();
    widget.ctx.onSubmit(
      RelaxActivitySubmission(
        subcategory: _selected!,
        title: _titleController.text.trim(),
        timeFrom: _from!,
        timeTo: _to!,
      ),
      source: InputSource.keyboard,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles;

    return BlocProvider<RelaxSubcategoriesCubit>.value(
      value: _cubit,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Activity',
            textAlign: TextAlign.center,
            style: textStyle.body.sfRBody16.copyWith(
              color: colors.textColors.textGrey700,
            ),
          ),
          SizedBox(height: 8.h),
          TextField(
            controller: _titleController,
            textAlign: TextAlign.center,
            minLines: 1,
            maxLines: 3,
            textCapitalization: TextCapitalization.sentences,
            textInputAction: TextInputAction.done,
            style: textStyle.heading.cDSBHead36.copyWith(
              color: colors.textColors.textBrand900,
              fontSize: 30.sp,
            ),
            decoration: InputDecoration(
              hintText: 'Name the activity',
              hintStyle: textStyle.heading.cDSBHead36.copyWith(
                color: colors.textColors.textBlack.withValues(alpha: 0.2),
                fontSize: 30.sp,
              ),
              isCollapsed: true,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
            ),
          ),
          SizedBox(height: 24.h),
          BlocBuilder<RelaxSubcategoriesCubit, RelaxSubcategoriesState>(
            builder: (context, state) {
              if (state.isLoading) {
                return const _StatusBox(
                  child: ExcludeSemantics(child: CircularProgressIndicator()),
                );
              }
              if (state.hasError) {
                return _StatusBox(
                  child: _RetryMessage(
                    message: state.error?.message ?? 'Could not load categories',
                    onRetry: _cubit.load,
                  ),
                );
              }
              if (state.isEmpty) {
                return const _StatusBox(child: Text('No categories yet'));
              }
              return _SubcategoryChips(
                options: state.subcategories,
                selected: _selected,
                onSelect: (s) => setState(() => _selected = s),
              );
            },
          ),
          SizedBox(height: 24.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: RelaxTimeField(
                  label: 'From',
                  value: _from?.format(context),
                  onTap: () => _pick(isFrom: true),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: RelaxTimeField(
                  label: 'To',
                  value: _to?.format(context),
                  onTap: () => _pick(isFrom: false),
                ),
              ),
            ],
          ),
          SizedBox(height: 28.h),
          PrimarySolidButton(
            onPressed: _canSubmit ? _submit : null,
            state: _canSubmit ? ButtonState.enabled : ButtonState.disabled,
            label: widget.ctx.config.ctaLabel,
          ),
          SizedBox(height: 24.h),
        ],
      ),
    );
  }
}

/// Pill chip mirroring `ActivitiesButton` on the leisure screen — replicated
/// because flow_engine can't depend on leisure_relaxation.
class _SubcategoryChips extends StatelessWidget {
  const _SubcategoryChips({
    required this.options,
    required this.selected,
    required this.onSelect,
  });

  final List<RelaxSubcategory> options;
  final RelaxSubcategory? selected;
  final ValueChanged<RelaxSubcategory> onSelect;

  static const _duration = Duration(milliseconds: 200);

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles.body;

    return Wrap(
      spacing: 10.w,
      runSpacing: 10.h,
      alignment: WrapAlignment.center,
      children: [
        for (final option in options)
          GestureDetector(
            onTap: () => onSelect(option),
            behavior: HitTestBehavior.opaque,
            child: AnimatedContainer(
              width: 150.w,
              height: 71.h,
              duration: _duration,
              curve: Curves.easeOut,
              decoration: BoxDecoration(
                color:
                    option.id == selected?.id ? colors.button.secondary50 : colors.bgColors.bgWhite,
                borderRadius: BorderRadius.circular(100.r),
                border: Border.all(
                  color: option.id == selected?.id
                      ? colors.button.secondary600
                      : colors.colorTransparent.transparent,
                ),
              ),
              child: Center(
                child: AnimatedDefaultTextStyle(
                  textAlign: TextAlign.center,
                  duration: _duration,
                  style: textStyle.sfMBody16.copyWith(
                    color: option.id == selected?.id
                        ? colors.button.secondary600
                        : colors.textColors.textBrand900,
                  ),
                  child: Text(option.name),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _StatusBox extends StatelessWidget {
  const _StatusBox({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => SizedBox(
        height: 96.h,
        child: Center(child: child),
      );
}

class _RetryMessage extends StatelessWidget {
  const _RetryMessage({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.themes.textStyles;
    final textColors = context.themes.colors.textColors;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          message,
          textAlign: TextAlign.center,
          style: textStyles.body.rBody14.copyWith(
            color: textColors.textGrey700,
          ),
        ),
        TextButton(onPressed: onRetry, child: const Text('Retry')),
      ],
    );
  }
}
