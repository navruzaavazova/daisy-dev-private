import 'dart:async';

import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/social/meet_up_suggestion.dart';
import 'package:flow_engine/features/social/meeting_flow_data.dart';
import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/step_registry.dart';
import 'package:flutter/material.dart';

// Notes step for the social/meet-up flow. Combines the free-text notes field
// with the "quick suggestion" grid the designer split across two screens — they
// share state (picking a suggestion pre-fills the notes), so they live in one
// widget and one flow step.
//
// Mirrors the notes + suggestion logic from `PlanMeetUpScreen`: tapping a
// suggestion fills the notes with its description; tapping the selected one
// again clears it (only if the text is still the auto-filled value, so manual
// edits are preserved).
//
// The notes step is optional, so the host's shared confirm button is always
// enabled — submitting with an empty field simply records no notes.
class NotesSuggestionStepWidget extends StatefulWidget {
  const NotesSuggestionStepWidget({required this.ctx, super.key});

  final FlowStepContext ctx;

  @override
  State<NotesSuggestionStepWidget> createState() =>
      _NotesSuggestionStepWidgetState();
}

class _NotesSuggestionStepWidgetState extends State<NotesSuggestionStepWidget>
    with StepSubmitBinding<NotesSuggestionStepWidget> {
  late final TextEditingController _controller;
  StreamSubscription<String>? _transcriptSub;
  Timer? _typewriter;
  MeetUpSuggestion? _selected;

  @override
  FlowStepContext get stepContext => widget.ctx;

  // Optional step — always confirmable. An empty submit just means "no notes".
  @override
  bool get canStepSubmit => true;

  @override
  void submitStep() => widget.ctx
      .onSubmit(_controller.text.trim(), source: InputSource.keyboard);

  @override
  void initState() {
    super.initState();
    final data = widget.ctx.data;
    final seeded = data is MeetingData ? data.notes : null;
    _controller = TextEditingController(text: seeded ?? '');
    _transcriptSub = widget.ctx.voiceTranscripts?.listen(_handleTranscript);
    initStepSubmit();
  }

  @override
  void dispose() {
    disposeStepSubmit();
    _transcriptSub?.cancel();
    _typewriter?.cancel();
    _controller.dispose();
    super.dispose();
  }

  // Live typewriter fill from a spoken transcript, matching the title step.
  void _handleTranscript(String transcript) {
    if (!mounted) return;
    _typewriter?.cancel();
    setState(() => _selected = null);
    _controller.text = '';
    final chars = transcript.characters.toList();
    var i = 0;
    _typewriter = Timer.periodic(const Duration(milliseconds: 28), (t) {
      if (!mounted || i >= chars.length) {
        t.cancel();
        return;
      }
      _controller
        ..text = _controller.text + chars[i]
        ..selection = TextSelection.collapsed(offset: _controller.text.length);
      i++;
    });
  }

  // Picking a suggestion pre-fills the notes; tapping the selected one again
  // clears the selection (and the auto-filled text, if it wasn't edited).
  void _onSuggestionSelected(MeetUpSuggestion suggestion) {
    setState(() {
      if (_selected == suggestion) {
        if (_controller.text.trim() == suggestion.description) {
          _controller.clear();
        }
        _selected = null;
      } else {
        _selected = suggestion;
        _controller
          ..text = suggestion.description
          ..selection =
              TextSelection.collapsed(offset: suggestion.description.length);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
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
        _NotesField(
          controller: _controller,
          hintText: widget.ctx.config.hint ?? 'Add a note',
        ),
        SizedBox(height: 24.h),
        Text(
          'Any Quick Suggestion?',
          style: textStyle.heading.cDSBHead30.copyWith(
            color: color.textColors.textStaticBlack,
          ),
        ),
        SizedBox(height: 16.h),
        _SuggestionGrid(
          selected: _selected,
          onSelect: _onSuggestionSelected,
        ),
      ],
    );
  }
}

class _NotesField extends StatelessWidget {
  const _NotesField({required this.controller, required this.hintText});

  final TextEditingController controller;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: colors.bgColors.bgWhite,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: colors.containerColors.strokeSoftBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 12.h),
            child: Container(
              width: 34.r,
              height: 34.r,
              decoration: BoxDecoration(
                color: colors.bgColors.bgWeak50,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.sticky_note_2_outlined,
                size: 18.sp,
                color: colors.textColors.textGrey800,
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: TextField(
              controller: controller,
              minLines: 1,
              maxLines: 4,
              textCapitalization: TextCapitalization.sentences,
              style: context.themes.textStyles.body.rBody16
                  .copyWith(color: colors.textColors.textStaticBlack),
              decoration: InputDecoration(
                isCollapsed: true,
                contentPadding: EdgeInsets.symmetric(vertical: 18.h),
                border: InputBorder.none,
                hintText: hintText,
                hintStyle: context.themes.textStyles.body.rBody16
                    .copyWith(color: colors.textColors.textGrey700),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SuggestionGrid extends StatelessWidget {
  const _SuggestionGrid({required this.selected, required this.onSelect});

  final MeetUpSuggestion? selected;
  final ValueChanged<MeetUpSuggestion> onSelect;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: MeetUpSuggestion.values.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14.w,
        mainAxisSpacing: 14.h,
        mainAxisExtent: 64.h,
      ),
      itemBuilder: (context, index) {
        final suggestion = MeetUpSuggestion.values[index];
        return _SuggestionChip(
          suggestion: suggestion,
          isSelected: suggestion == selected,
          onTap: () => onSelect(suggestion),
        );
      },
    );
  }
}

class _SuggestionChip extends StatelessWidget {
  const _SuggestionChip({
    required this.suggestion,
    required this.isSelected,
    required this.onTap,
  });

  final MeetUpSuggestion suggestion;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final radius = BorderRadius.circular(100.r);

    // Designer's pill button: white fill + soft border (lavender fill + accent
    // border when selected). Icon and label keep the suggestion's own accent
    // colour so the palette stays as-is.
    return Material(
      color: isSelected
          ? colors.containerColors.secondarySoftBg
          : colors.bgColors.bgWhite,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Container(
          alignment: Alignment.centerLeft,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            borderRadius: radius,
            border: Border.all(
              color: isSelected
                  ? colors.containerColors.secondaryBorder
                  : colors.containerColors.strokeSoftBorder,
              width: isSelected ? 1.5 : 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Icon(suggestion.icon, size: 20.sp, color: suggestion.color),
              SizedBox(width: 8.w),
              Flexible(
                child: Text(
                  suggestion.label,
                  overflow: TextOverflow.ellipsis,
                  style: context.themes.textStyles.body.sfMBody14.copyWith(
                    color: suggestion.color,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
