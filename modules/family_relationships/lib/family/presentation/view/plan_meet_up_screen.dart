import 'package:actions/actions.dart';
import 'package:calendars/calendars.dart';
import 'package:common_base/common_base.dart';
import 'package:family_relationships/family/domain/models/meet_up_suggestion.dart';
import 'package:family_relationships/family/domain/models/plan_meet_up_params.dart';
import 'package:family_relationships/family/data/store/meet_up_calendar_store.dart';
import 'package:family_relationships/family/presentation/bloc/plan_meet_up/plan_meet_up_bloc.dart';
import 'package:family_relationships/family/presentation/router/plan_meet_up_router.dart';
import 'package:family_relationships/family/presentation/widgets/meet_up_success_sheet.dart';
import 'package:family_relationships/localization/localization.dart';
import 'package:family_relationships/people/domain/model/person.dart';
import 'package:flutter/material.dart';
import 'package:network/network.dart';


class PlanMeetUpScreen extends StatefulWidget {
  const PlanMeetUpScreen({required this.router, this.event, super.key});

  final PlanMeetUpRouter router;

  /// When provided, the form opens in edit mode: pre-filled from this event and
  /// submitting issues a `PATCH /events/{id}/` instead of creating a new one.
  final EventResponseModel? event;

  @override
  State<PlanMeetUpScreen> createState() => _PlanMeetUpScreenState();
}

class _PlanMeetUpScreenState extends State<PlanMeetUpScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  DateTime _date = DateTime.now();
  TimeOfDay _time = TimeOfDay.now();
  MeetUpSuggestion? _suggestion;
  List<Person> _attendees = const [];

  /// Optional device-calendar mirroring (Apple / a synced Google calendar).
  /// When [_syncToCalendar] is on, the meet-up is also written to
  /// [_calendarId] after it's created on the backend. Both are seeded from (and
  /// saved back to) [_calendarStore] so the choice persists across meet-ups.
  final _calendarStore = GetIt.I<MeetUpCalendarStore>();
  bool _syncToCalendar = false;
  String? _calendarId;

  /// The start/end of the most recent submit, replayed when the backend
  /// confirms success so the device-calendar event matches what was saved.
  DateTime? _lastSubmittedStart;
  DateTime? _lastSubmittedEnd;

  bool get _isEdit => widget.event != null;

  @override
  void initState() {
    super.initState();
    final event = widget.event;
    if (event != null) {
      // Edit mode: seed the form from the event. Device-calendar mirroring is
      // intentionally left off (there's no link to the existing calendar entry,
      // so re-writing would duplicate it).
      _titleController.text = event.title?.trim() ?? '';
      _descriptionController.text = event.description?.trim() ?? '';
      final start = event.startTime?.toLocal();
      if (start != null) {
        _date = start;
        _time = TimeOfDay.fromDateTime(start);
      }
      _attendees = _attendeesFrom(event.relatedPeopleDetails);
    } else {
      _syncToCalendar = _calendarStore.isEnabled;
      _calendarId = _calendarStore.targetCalendarId;
    }
  }

  /// Builds attendee [Person]s from the raw `related_people_details` maps so the
  /// edit form shows (and re-submits) the existing attendees.
  List<Person> _attendeesFrom(List<dynamic>? details) {
    if (details == null) return const [];
    final people = <Person>[];
    for (final raw in details) {
      if (raw is! Map) continue;
      final id = (raw['id'] as num?)?.toInt();
      if (id == null) continue;
      final name = [
        raw['full_name'],
        raw['display_name'],
        raw['name'],
        [raw['first_name'], raw['last_name']]
            .whereType<String>()
            .where((s) => s.trim().isNotEmpty)
            .join(' '),
      ].whereType<String>().firstWhere(
            (s) => s.trim().isNotEmpty,
            orElse: () => 'Person',
          );
      people.add(Person(id: id, displayName: name.trim()));
    }
    return people;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  String get _formattedDate => '${_date.day.toString().padLeft(2, '0')}.'
      '${_date.month.toString().padLeft(2, '0')}.${_date.year}';

  String get _formattedTime => _time.format(context);

  Future<void> _pickDate() async {
    final picked = await showDateSheet(
      context,
      initialDate: _date,
      title: 'Pick a day',
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _pickTime() async {
    final picked = await showTimeSheet(context, initialTime: _time, title: 'From');
    if (picked != null) setState(() => _time = picked);
  }

  /// Quick suggestions are optional. Picking one pre-fills the notes/
  /// description; tapping the selected one again clears the selection (and the
  /// auto-filled text, if untouched).
  void _onSuggestionSelected(MeetUpSuggestion suggestion) {
    setState(() {
      if (_suggestion == suggestion) {
        if (_descriptionController.text.trim() == suggestion.description) {
          _descriptionController.clear();
        }
        _suggestion = null;
      } else {
        _suggestion = suggestion;
        _descriptionController.text = suggestion.description;
      }
    });
  }

  Future<void> _pickAttendees() async {
    final result = await widget.router.navigateToRecentInteractions(context);
    if (!mounted || result == null) return;
    setState(() => _attendees = result);
  }

  Future<void> _openCalendarSync() async {
    final result = await showCalendarSyncSheet(
      context,
      enabled: _syncToCalendar,
      calendarId: _calendarId,
      title: 'Add to calendar',
      subtitle: 'Save this meet-up to a calendar on your phone.',
      toggleLabel: 'Save to calendar',
    );
    if (!mounted || result == null) return;
    setState(() {
      _syncToCalendar = result.enabled;
      _calendarId = result.calendarId;
    });
    // Remember the choice so the next meet-up defaults to it.
    await _calendarStore.save(
      enabled: result.enabled,
      calendarId: result.calendarId,
    );
  }

  /// Best-effort mirror of the just-created meet-up into the chosen device
  /// calendar. Permission was already granted when the user picked a calendar,
  /// so a failure here shouldn't block the (already-saved) meet-up. The created
  /// [eventId] is linked to the device entry so it can later be removed (on
  /// complete/delete).
  Future<void> _writeToDeviceCalendar(int? eventId) async {
    final calendarId = _calendarId;
    final start = _lastSubmittedStart;
    final end = _lastSubmittedEnd;
    if (!_syncToCalendar || calendarId == null || start == null || end == null) {
      return;
    }
    try {
      final deviceEventId = await GetIt.I<AppleCalendarService>().addEvent(
        calendarId: calendarId,
        title: _titleController.text.trim(),
        startTime: start,
        endTime: end,
      );
      if (eventId != null &&
          deviceEventId != null &&
          deviceEventId.isNotEmpty) {
        await _calendarStore.saveLink(eventId, calendarId, deviceEventId);
      }
    } catch (e) {
      debugPrint('PlanMeetUp: device calendar write failed — $e');
    }
  }

  void _submit() {
    final title = _titleController.text.trim();
    if (title.isEmpty) {
      context.showFailureSnackBar(
        const CustomFailure(title: 'Please add a title'),
      );
      return;
    }

    final start = DateTime(
      _date.year,
      _date.month,
      _date.day,
      _time.hour,
      _time.minute,
    );
    // No duration field on the form: keep the existing length when editing,
    // else default a new meet-up to one hour.
    final end = start.add(_meetUpDuration);

    // Remember for the device-calendar mirror replayed on backend success.
    _lastSubmittedStart = start;
    _lastSubmittedEnd = end;

    context.read<PlanMeetUpBloc>().add(
          SubmitMeetUpEvent(
            PlanMeetUpParams(
              eventId: widget.event?.id,
              title: title,
              description: _descriptionController.text.trim(),
              startTime: start,
              endTime: end,
              relatedPeople: _attendees.map((p) => p.id).toList(),
            ),
          ),
        );
  }

  /// Preserve the original duration when editing; one hour for a new meet-up.
  Duration get _meetUpDuration {
    final event = widget.event;
    final s = event?.startTime;
    final e = event?.endTime;
    if (s != null && e != null && e.isAfter(s)) return e.difference(s);
    return const Duration(hours: 1);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final locale = context.familyLocale;

    return Scaffold(
      backgroundColor: colors.bgColors.bgWeak50,
      appBar: MainTopBar(
        title: _isEdit ? 'Edit Meet-up' : locale.planMeetUp,
        onBackPressed: () => widget.router.back(context),
        // Calendar mirroring only applies when creating a meet-up.
        icon: _isEdit
            ? null
            : GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _openCalendarSync,
                child: Center(
                  child: Icon(
                    _syncToCalendar
                        ? Icons.event_available_rounded
                        : Icons.calendar_month_outlined,
                    size: 20.sp,
                    color: _syncToCalendar
                        ? colors.textColors.textBrand700
                        : colors.textColors.textGrey800,
                  ),
                ),
              ),
      ),
      body: BlocListener<PlanMeetUpBloc, PlanMeetUpState>(
        listenWhen: (prev, curr) => prev.status != curr.status,
        listener: (context, state) async {
          if (state.status.isSuccess) {
            // Editing doesn't re-mirror to the device calendar (no link exists).
            if (!_isEdit) await _writeToDeviceCalendar(state.createdEventId);
            if (!context.mounted) return;
            await MeetUpSuccessSheet.show(
              context,
              eventTitle: _titleController.text.trim(),
              kind: _isEdit
                  ? MeetUpSuccessKind.updated
                  : MeetUpSuccessKind.planned,
            );
            if (!context.mounted) return;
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
                  // TODO(l10n): add `title`/`addTitle` keys to the family locale.
                  _FieldLabel('Title'),
                  SizedBox(height: 8.h),
                  _InputField(
                    icon: Icons.title_rounded,
                    controller: _titleController,
                    hintText: 'Add title',
                  ),
                  SizedBox(height: 12.h),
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
                  _FieldLabel(locale.notes),
                  SizedBox(height: 8.h),
                  _InputField(
                    icon: Icons.sticky_note_2_outlined,
                    controller: _descriptionController,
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
                    onSelect: _onSuggestionSelected,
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
