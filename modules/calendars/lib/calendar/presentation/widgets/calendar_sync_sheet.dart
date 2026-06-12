import 'package:calendars/calendar/data/services/apple_calendar/apple_calendar_service.dart';
import 'package:calendars/calendar/domain/models/apple_calendar_model.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// Choice made in the calendar-sync sheet: whether device-calendar mirroring is
/// [enabled] and, if so, which writable [calendarId] to write into.
typedef CalendarSyncResult = ({bool enabled, String? calendarId});

/// Shared "sync to device calendar" bottom sheet used everywhere we let the
/// user mirror something (a work task, a family meet-up, …) into an on-device
/// calendar — Apple/iCloud, a synced Google calendar, or any local one, all via
/// [AppleCalendarService] / device_calendar.
///
/// It owns the whole interaction: requesting OS calendar permission (the first
/// `getCalendars` call prompts), listing writable calendars, a "save to
/// calendar" toggle, and calendar selection. It returns the chosen
/// [CalendarSyncResult] on **Save**, or `null` if dismissed — the caller decides
/// how to persist it (a settings store, one-shot event write, etc.). Keeping
/// persistence out of here is what lets both flows share this one widget.
///
/// [title]/[subtitle]/[toggleLabel] let each call site phrase it for its
/// context while the look and behaviour stay identical.
Future<CalendarSyncResult?> showCalendarSyncSheet(
  BuildContext context, {
  required bool enabled,
  required String? calendarId,
  String title = 'Add to calendar',
  String subtitle = 'Save this to a calendar on your phone.',
  String toggleLabel = 'Save to calendar',
}) {
  final colors = context.themes.colors;
  return showModalBottomSheet<CalendarSyncResult>(
    context: context,
    isScrollControlled: true,
    backgroundColor: colors.bgColors.bgWhite,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
    ),
    builder: (_) => _CalendarSyncSheet(
      enabled: enabled,
      calendarId: calendarId,
      title: title,
      subtitle: subtitle,
      toggleLabel: toggleLabel,
    ),
  );
}

class _CalendarSyncSheet extends StatefulWidget {
  const _CalendarSyncSheet({
    required this.enabled,
    required this.calendarId,
    required this.title,
    required this.subtitle,
    required this.toggleLabel,
  });

  final bool enabled;
  final String? calendarId;
  final String title;
  final String subtitle;
  final String toggleLabel;

  @override
  State<_CalendarSyncSheet> createState() => _CalendarSyncSheetState();
}

class _CalendarSyncSheetState extends State<_CalendarSyncSheet> {
  final _service = GetIt.I<AppleCalendarService>();

  bool _loading = true;
  List<AppleCalendarModel> _calendars = const [];
  late bool _enabled = widget.enabled;
  String? _selectedId;

  @override
  void initState() {
    super.initState();
    _selectedId = widget.calendarId;
    _load();
  }

  Future<void> _load() async {
    // getCalendars() requests OS calendar permission on first call.
    final all = await _service.getCalendars();
    final writable = all.where((c) => !c.isReadOnly).toList();
    if (!mounted) return;
    setState(() {
      _calendars = writable;
      // Keep a still-valid prior choice, else fall back to the default calendar.
      final hasPrior = writable.any((c) => c.id == _selectedId);
      if (!hasPrior) _selectedId = _defaultTargetId(writable);
      _loading = false;
    });
  }

  String? _defaultTargetId(List<AppleCalendarModel> writable) {
    if (writable.isEmpty) return null;
    final def = writable.where((c) => c.isDefault);
    return def.isNotEmpty ? def.first.id : writable.first.id;
  }

  void _setEnabled(bool value) {
    setState(() {
      _enabled = value;
      if (value && _selectedId == null) {
        _selectedId = _defaultTargetId(_calendars);
      }
    });
  }

  void _selectCalendar(String id) {
    setState(() {
      _selectedId = id;
      _enabled = true;
    });
  }

  void _save() {
    final hasTarget = _enabled && _selectedId != null;
    Navigator.of(context).pop(
      (enabled: hasTarget, calendarId: hasTarget ? _selectedId : null),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(24.w, 24.h, 24.w, 8.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: textStyles.heading.sbHead20.copyWith(
                          color: colors.textColors.textStaticBlack,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        widget.subtitle,
                        style: textStyles.body.rBody14.copyWith(
                          color: colors.textColors.textGrey700,
                        ),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    width: 36.r,
                    height: 36.r,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: colors.bgColors.bgWeak50,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.close,
                      size: 18.sp,
                      color: colors.textColors.textGrey700,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),
            if (_loading)
              Padding(
                padding: EdgeInsets.symmetric(vertical: 32.h),
                child: const Center(
                  child: ExcludeSemantics(child: CircularProgressIndicator()),
                ),
              )
            else if (_calendars.isEmpty)
              Padding(
                padding: EdgeInsets.symmetric(vertical: 16.h),
                child: Text(
                  'No writable calendars found. Grant calendar access in '
                  'Settings, then reopen this sheet.',
                  style: textStyles.body.rBody14.copyWith(
                    color: colors.textColors.textGrey700,
                  ),
                ),
              )
            else ...[
              _SyncToggle(
                label: widget.toggleLabel,
                enabled: _enabled,
                onChanged: _setEnabled,
              ),
              SizedBox(height: 16.h),
              Text(
                'Calendars',
                style: textStyles.body.rBody14.copyWith(
                  color: colors.textColors.textGrey700,
                ),
              ),
              SizedBox(height: 8.h),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  itemCount: _calendars.length,
                  separatorBuilder: (_, __) => SizedBox(height: 8.h),
                  itemBuilder: (_, i) {
                    final cal = _calendars[i];
                    return _CalendarTile(
                      calendar: cal,
                      selected: _enabled && cal.id == _selectedId,
                      onTap: () => _selectCalendar(cal.id),
                    );
                  },
                ),
              ),
              SizedBox(height: 20.h),
              PrimarySolidButton(label: 'Save', onPressed: _save),
            ],
          ],
        ),
      ),
    );
  }
}

/// The consolidated "Calendar Sync" settings sheet (opened from profile
/// Settings). Unlike [showCalendarSyncSheet] — a one-shot picker for a single
/// flow — this owns the app-wide preference in [CalendarSyncStore]: one shared
/// destination calendar plus independent Work / Family toggles. Returns `true`
/// if the user saved a change, `false`/`null` otherwise.
Future<bool?> showCalendarSyncSettingsSheet(BuildContext context) {
  final colors = context.themes.colors;
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    backgroundColor: colors.bgColors.bgWhite,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
    ),
    builder: (_) => const _CalendarSyncSettingsSheet(),
  );
}

class _CalendarSyncSettingsSheet extends StatefulWidget {
  const _CalendarSyncSettingsSheet();

  @override
  State<_CalendarSyncSettingsSheet> createState() =>
      _CalendarSyncSettingsSheetState();
}

class _CalendarSyncSettingsSheetState
    extends State<_CalendarSyncSettingsSheet> {
  final _service = GetIt.I<AppleCalendarService>();
  final _store = GetIt.I<CalendarSyncStore>();

  bool _loading = true;
  List<AppleCalendarModel> _calendars = const [];
  late bool _workEnabled = _store.workEnabled;
  late bool _familyEnabled = _store.familyEnabled;
  String? _selectedId;

  bool get _anyEnabled => _workEnabled || _familyEnabled;

  @override
  void initState() {
    super.initState();
    _selectedId = _store.targetCalendarId;
    _load();
  }

  Future<void> _load() async {
    // getCalendars() requests OS calendar permission on first call.
    final all = await _service.getCalendars();
    final writable = all.where((c) => !c.isReadOnly).toList();
    if (!mounted) return;
    setState(() {
      _calendars = writable;
      final hasPrior = writable.any((c) => c.id == _selectedId);
      if (!hasPrior) _selectedId = _defaultTargetId(writable);
      _loading = false;
    });
  }

  String? _defaultTargetId(List<AppleCalendarModel> writable) {
    if (writable.isEmpty) return null;
    final def = writable.where((c) => c.isDefault);
    return def.isNotEmpty ? def.first.id : writable.first.id;
  }

  void _setWorkEnabled(bool value) => setState(() {
        _workEnabled = value;
        if (value) _selectedId ??= _defaultTargetId(_calendars);
      });

  void _setFamilyEnabled(bool value) => setState(() {
        _familyEnabled = value;
        if (value) _selectedId ??= _defaultTargetId(_calendars);
      });

  void _selectCalendar(String id) => setState(() => _selectedId = id);

  Future<void> _save() async {
    // A target is only meaningful when something is being synced.
    final target = _anyEnabled ? _selectedId : null;
    await _store.save(
      workEnabled: _workEnabled,
      familyEnabled: _familyEnabled,
      targetCalendarId: target,
    );
    if (!mounted) return;
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(24.w, 24.h, 24.w, 8.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Calendar Sync',
                        style: textStyles.heading.sbHead20.copyWith(
                          color: colors.textColors.textStaticBlack,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        'Mirror your tasks and meet-ups into a calendar on '
                        'this device.',
                        style: textStyles.body.rBody14.copyWith(
                          color: colors.textColors.textGrey700,
                        ),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    width: 36.r,
                    height: 36.r,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: colors.bgColors.bgWeak50,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.close,
                      size: 18.sp,
                      color: colors.textColors.textGrey700,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),
            if (_loading)
              Padding(
                padding: EdgeInsets.symmetric(vertical: 32.h),
                child: const Center(
                  child: ExcludeSemantics(child: CircularProgressIndicator()),
                ),
              )
            else if (_calendars.isEmpty)
              Padding(
                padding: EdgeInsets.symmetric(vertical: 16.h),
                child: Text(
                  'No writable calendars found. Grant calendar access in '
                  'Settings, then reopen this sheet.',
                  style: textStyles.body.rBody14.copyWith(
                    color: colors.textColors.textGrey700,
                  ),
                ),
              )
            else ...[
              _SyncToggle(
                label: 'Sync work tasks',
                enabled: _workEnabled,
                onChanged: _setWorkEnabled,
              ),
              SizedBox(height: 8.h),
              _SyncToggle(
                label: 'Sync family meet-ups',
                enabled: _familyEnabled,
                onChanged: _setFamilyEnabled,
              ),
              SizedBox(height: 16.h),
              Text(
                'Calendar',
                style: textStyles.body.rBody14.copyWith(
                  color: colors.textColors.textGrey700,
                ),
              ),
              SizedBox(height: 8.h),
              // Dimmed when nothing is being synced — the destination is shared
              // by both toggles, so it's only relevant once one is on.
              Flexible(
                child: Opacity(
                  opacity: _anyEnabled ? 1 : 0.4,
                  child: IgnorePointer(
                    ignoring: !_anyEnabled,
                    child: ListView.separated(
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      itemCount: _calendars.length,
                      separatorBuilder: (_, __) => SizedBox(height: 8.h),
                      itemBuilder: (_, i) {
                        final cal = _calendars[i];
                        return _CalendarTile(
                          calendar: cal,
                          selected: _anyEnabled && cal.id == _selectedId,
                          onTap: () => _selectCalendar(cal.id),
                        );
                      },
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              PrimarySolidButton(label: 'Save', onPressed: _save),
            ],
          ],
        ),
      ),
    );
  }
}

class _SyncToggle extends StatelessWidget {
  const _SyncToggle({
    required this.label,
    required this.enabled,
    required this.onChanged,
  });

  final String label;
  final bool enabled;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: colors.bgColors.bgWhite,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: colors.containerColors.strokeSoftBorder),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: textStyles.body.rBody16.copyWith(
                color: colors.textColors.textStaticBlack,
              ),
            ),
          ),
          Switch.adaptive(
            value: enabled,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

class _CalendarTile extends StatelessWidget {
  const _CalendarTile({
    required this.calendar,
    required this.selected,
    required this.onTap,
  });

  final AppleCalendarModel calendar;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        decoration: BoxDecoration(
          color: colors.bgColors.bgWhite,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: selected
                ? colors.textColors.textBrand700
                : colors.containerColors.strokeSoftBorder,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _providerLabel(calendar),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textStyles.body.rBody16.copyWith(
                      color: colors.textColors.textStaticBlack,
                    ),
                  ),
                  if (calendar.name.isNotEmpty) ...[
                    SizedBox(height: 2.h),
                    Text(
                      calendar.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textStyles.body.rBody14.copyWith(
                        color: colors.textColors.textGrey700,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (selected)
              Icon(
                Icons.check_circle,
                color: colors.textColors.textBrand700,
                size: 20.r,
              ),
          ],
        ),
      ),
    );
  }

  /// Friendly provider name for the tile's title — derived from the OS-reported
  /// account so the list reads "Apple Calendar", "Google Calendar", … instead
  /// of an opaque per-calendar name. Falls back to the raw account.
  String _providerLabel(AppleCalendarModel c) {
    final acc = c.accountName.toLowerCase();
    final type = c.accountType.toLowerCase();
    bool has(String needle) => acc.contains(needle) || type.contains(needle);

    if (has('google') || has('gmail')) return 'Google Calendar';
    if (has('outlook') || has('hotmail') || has('exchange')) {
      return 'Outlook Calendar';
    }
    if (has('yahoo')) return 'Yahoo Calendar';
    if (has('icloud') ||
        has('caldav') ||
        has('local') ||
        has('birthday') ||
        has('subscription')) {
      return 'Apple Calendar';
    }
    return c.accountName.isNotEmpty ? c.accountName : 'Calendar';
  }
}
