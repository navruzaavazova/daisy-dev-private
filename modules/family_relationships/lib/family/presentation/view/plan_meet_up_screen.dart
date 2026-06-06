import 'package:common_base/common_base.dart';
import 'package:family_relationships/family/domain/models/meet_up_suggestion.dart';
import 'package:family_relationships/family/domain/models/plan_meet_up_params.dart';
import 'package:family_relationships/family/presentation/bloc/plan_meet_up/plan_meet_up_bloc.dart';
import 'package:family_relationships/family/presentation/router/plan_meet_up_router.dart';
import 'package:family_relationships/localization/localization.dart';
import 'package:family_relationships/people/domain/model/person.dart';
import 'package:flutter/material.dart';
import 'package:network/network.dart';


class PlanMeetUpScreen extends StatefulWidget {
  const PlanMeetUpScreen({required this.router, super.key});

  final PlanMeetUpRouter router;

  @override
  State<PlanMeetUpScreen> createState() => _PlanMeetUpScreenState();
}

class _PlanMeetUpScreenState extends State<PlanMeetUpScreen> {
  final _locationController = TextEditingController(text: 'Dubai');
  final _notesController =
      TextEditingController(text: 'Discuss for some business Idea');

  DateTime _date = DateTime(2026, 3, 12);
  TimeOfDay _time = const TimeOfDay(hour: 15, minute: 0);
  MeetUpSuggestion? _suggestion = MeetUpSuggestion.coffeeShop;
  List<Person> _attendees = const [];

  @override
  void dispose() {
    _locationController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  String get _formattedDate => '${_date.day.toString().padLeft(2, '0')}.'
      '${_date.month.toString().padLeft(2, '0')}.${_date.year}';

  String get _formattedTime => _time.format(context);

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(context: context, initialTime: _time);
    if (picked != null) setState(() => _time = picked);
  }

  Future<void> _pickAttendees() async {
    final result = await widget.router.navigateToRecentInteractions(context);
    if (!mounted || result == null) return;
    setState(() => _attendees = result);
  }

  void _submit() {
    context.read<PlanMeetUpBloc>().add(
          SubmitMeetUpEvent(
            PlanMeetUpParams(
              date: _date,
              time: _formattedTime,
              location: _locationController.text.trim(),
              notes: _notesController.text.trim(),
              suggestion: _suggestion,
              contactIds: _attendees.map((p) => p.id).toList(),
            ),
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final locale = context.familyLocale;

    return Scaffold(
      backgroundColor: colors.bgColors.bgWeak50,
      appBar: MainTopBar(
        title: locale.planMeetUp,
        onBackPressed: () => widget.router.back(context),
      ),
      body: BlocListener<PlanMeetUpBloc, PlanMeetUpState>(
        listenWhen: (prev, curr) => prev.status != curr.status,
        listener: (context, state) {
          if (state.status.isSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${locale.planMeetUp} ✓')),
            );
            widget.router.back(context);
          } else if (state.status.isError) { 
            context.showFailureSnackBar(
              state.error ?? const CustomFailure(title: 'Something went wrong'),
            );
          }
        },
        child: Stack(
          fit: StackFit.loose,
          alignment: Alignment.bottomCenter,
          children: [
            SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _AttendeesRow(
                    attendees: _attendees,
                    onTap: _pickAttendees,
                  ),
                  SizedBox(height: 24.h),
                  _FieldLabel(locale.date),
                  SizedBox(height: 8.h),
                  _PickerField(
                    icon: Icons.calendar_today_outlined,
                    value: _formattedDate,
                    onTap: _pickDate,
                  ),
                  SizedBox(height: 12.h),
                  _FieldLabel(locale.time),
                  SizedBox(height: 8.h),
                  _PickerField(
                    icon: Icons.access_time_rounded,
                    value: _formattedTime,
                    onTap: _pickTime,
                  ),
                  SizedBox(height: 12.h),
                  _FieldLabel(locale.location),
                  SizedBox(height: 8.h),
                  _InputField(
                    icon: Icons.location_on_outlined,
                    controller: _locationController,
                    hintText: locale.addLocation,
                  ),
                  SizedBox(height: 12.h),
                  _FieldLabel(locale.notes),
                  SizedBox(height: 8.h),
                  _InputField(
                    icon: Icons.sticky_note_2_outlined,
                    controller: _notesController,
                    hintText: locale.addNotes,
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    locale.quickSuggestion,
                    style: context.themes.textStyles.heading.cDSBHead30
                        .copyWith(color: colors.textColors.textStaticBlack),
                  ),
                  SizedBox(height: 16.h),
                  _SuggestionGrid(
                    selected: _suggestion,
                    onSelect: (s) => setState(() => _suggestion = s),
                  ),
                ],
              ),
            ),
            BlocBuilder<PlanMeetUpBloc, PlanMeetUpState>(
              builder: (context, state) => Padding(
                  padding: const EdgeInsets.all(16),
                  child: PrimarySolidButton(
                    label: locale.update,
                    isLoading: state.isSubmitting,
                    onPressed: _submit,
                  ),
                ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AttendeesRow extends StatelessWidget {
  const _AttendeesRow({required this.attendees, required this.onTap});

  /// Currently selected attendees, returned from the picker.
  final List<Person> attendees;
  final VoidCallback onTap;

  static const _size = 40.0;
  static const _overlap = 20.0;
  static const _maxVisible = 4;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final palette = [
      colors.containerColors.lavender,
      colors.containerColors.sage,
      colors.containerColors.sky,
      colors.containerColors.olive,
    ];

    final visible = attendees.take(_maxVisible).toList();
    final extra = attendees.length - visible.length;
    final step = (_size - _overlap).w;

    // Slots laid left→right: attendee avatars, optional "+N" bubble, add button.
    final bubbles = <Widget>[
      for (var i = 0; i < visible.length; i++)
        _initialsBubble(context, visible[i].initials, palette[i % palette.length]),
      if (extra > 0) _initialsBubble(context, '+$extra', colors.bgColors.bgWeak50),
      _addBubble(context),
    ];

    // The whole cluster is the tap target → opens the attendee picker.
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: _size.r,
            width: _size.w + step * (bubbles.length - 1),
            child: Stack(
              children: [
                for (var i = 0; i < bubbles.length; i++)
                  Positioned(left: step * i, child: bubbles[i]),
              ],
            ),
          ),
          if (attendees.isEmpty) ...[
            SizedBox(width: 12.w),
            Text(
              'Add attendees',
              style: context.themes.textStyles.body.rBody14
                  .copyWith(color: colors.textColors.textGrey700),
            ),
          ],
        ],
      ),
    );
  }

  Widget _initialsBubble(BuildContext context, String text, Color color) {
    final colors = context.themes.colors;
    return Container(
      width: _size.r,
      height: _size.r,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: colors.bgColors.bgWeak50, width: 2),
      ),
      child: Text(
        text,
        style: context.themes.textStyles.body.sbBody12
            .copyWith(color: colors.textColors.textStaticBlack),
      ),
    );
  }

  Widget _addBubble(BuildContext context) {
    final colors = context.themes.colors;
    return Container(
      width: _size.r,
      height: _size.r,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.bgColors.bgWhite,
        shape: BoxShape.circle,
        border: Border.all(color: colors.bgColors.bgWeak50, width: 2),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0F000000),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Icon(
        Icons.add,
        color: colors.textColors.textStaticBlack,
        size: 24.sp,
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    return Text(
      text,
      style: context.themes.textStyles.body.rBody14
          .copyWith(color: colors.textColors.textStaticBlack),
    );
  }
}


class _PickerField extends StatelessWidget {
  const _PickerField({
    required this.icon,
    required this.value,
    required this.onTap,
  });

  final IconData icon;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    return Material(
      color: colors.bgColors.bgWhite,
      borderRadius: BorderRadius.circular(16.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.r),
        child: Container(
          height: 58.h,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: colors.containerColors.strokeSoftBorder),
          ),
          child: Row(
            children: [
              _LeadingIcon(icon: icon),
              SizedBox(width: 12.w),
              Text(
                value,
                style: context.themes.textStyles.body.rBody14
                    .copyWith(color: colors.textColors.textStaticBlack),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InputField extends StatelessWidget {
  const _InputField({
    required this.icon,
    required this.controller,
    required this.hintText,
  });

  final IconData icon;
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
        children: [
          _LeadingIcon(icon: icon),
          SizedBox(width: 12.w),
          Expanded(
            child: TextField(
              controller: controller,
              style: context.themes.textStyles.body.rBody14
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

class _LeadingIcon extends StatelessWidget {
  const _LeadingIcon({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    return Container(
      width: 34.r,
      height: 34.r,
      decoration: BoxDecoration(
        color: colors.bgColors.bgWeak50,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 18.sp, color: colors.textColors.textGrey800),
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
    final accent = colors.textColors.textTertiary600;
    final radius = BorderRadius.circular(40.r);

    return Material(
      color: isSelected
          ? colors.containerColors.secondarySoftBg
          : colors.bgColors.bgWhite,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Container(
          alignment: Alignment.center,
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
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                suggestion.icon,
                size: 20.sp,
                color: isSelected ? colors.textColors.textBrand700 : accent,
              ),
              SizedBox(width: 8.w),
              Text(
                suggestion.label,
                style: context.themes.textStyles.body.sfMBody14.copyWith(
                  color: isSelected ? colors.textColors.textBrand700 : accent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
