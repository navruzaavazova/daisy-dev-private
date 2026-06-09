import 'package:common_base/common_base.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


Future<TimeOfDay?> showTimeSheet(
  BuildContext context, {
  TimeOfDay? initialTime,
  String title = 'From',
}) {
  return showModalBottomSheet<TimeOfDay>(
    context: context,
    isScrollControlled: true,
    backgroundColor: context.themes.colors.bgColors.bgWhite,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
    ),
    builder: (_) => _TimeSheet(
      title: title,
      initial: initialTime ?? TimeOfDay.now(),
    ),
  );
}

class _TimeSheet extends StatefulWidget {
  const _TimeSheet({required this.title, required this.initial});

  final String title;
  final TimeOfDay initial;

  @override
  State<_TimeSheet> createState() => _TimeSheetState();
}

class _TimeSheetState extends State<_TimeSheet> {
  static const _itemExtent = 48.0;

  late int _hourIndex; // 0..11 → hours 1..12
  late int _minuteIndex; // 0..59
  late int _periodIndex; // 0 = AM, 1 = PM

  late final FixedExtentScrollController _hourCtrl;
  late final FixedExtentScrollController _minuteCtrl;
  late final FixedExtentScrollController _periodCtrl;

  @override
  void initState() {
    super.initState();
    final h = widget.initial.hour;
    _periodIndex = h >= 12 ? 1 : 0;
    final h12 = h % 12 == 0 ? 12 : h % 12;
    _hourIndex = h12 - 1;
    _minuteIndex = widget.initial.minute;

    _hourCtrl = FixedExtentScrollController(initialItem: _hourIndex);
    _minuteCtrl = FixedExtentScrollController(initialItem: _minuteIndex);
    _periodCtrl = FixedExtentScrollController(initialItem: _periodIndex);
  }

  @override
  void dispose() {
    _hourCtrl.dispose();
    _minuteCtrl.dispose();
    _periodCtrl.dispose();
    super.dispose();
  }

  void _save() {
    final hour12 = _hourIndex + 1;
    final isPm = _periodIndex == 1;
    final hour24 = isPm
        ? (hour12 == 12 ? 12 : hour12 + 12)
        : (hour12 == 12 ? 0 : hour12);
    Navigator.of(context).pop(TimeOfDay(hour: hour24, minute: _minuteIndex));
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 0.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Text(
                  widget.title,
                  style: textStyles.heading.sbHead20.copyWith(
                    color: colors.textColors.textStaticBlack,
                  ),
                ),
                const Spacer(),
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
            SizedBox(
              height: _itemExtent.h * 5,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    height: _itemExtent.h,
                    decoration: BoxDecoration(
                      color: colors.bgColors.bgWeak50,
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: _Wheel(
                            controller: _hourCtrl,
                            itemExtent: _itemExtent.h,
                            count: 12,
                            selected: _hourIndex,
                            label: (i) => '${i + 1}',
                            onChanged: (i) => setState(() => _hourIndex = i),
                          ),
                        ),
                        Expanded(
                          child: _Wheel(
                            controller: _minuteCtrl,
                            itemExtent: _itemExtent.h,
                            count: 60,
                            selected: _minuteIndex,
                            label: (i) => i.toString().padLeft(2, '0'),
                            onChanged: (i) => setState(() => _minuteIndex = i),
                          ),
                        ),
                        Expanded(
                          child: _Wheel(
                            controller: _periodCtrl,
                            itemExtent: _itemExtent.h,
                            count: 2,
                            selected: _periodIndex,
                            label: (i) => i == 0 ? 'AM' : 'PM',
                            onChanged: (i) => setState(() => _periodIndex = i),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24.h),
            PrimarySolidButton(label: 'Save', onPressed: _save),
          ],
        ),
      ),
    );
  }
}

class _Wheel extends StatelessWidget {
  const _Wheel({
    required this.controller,
    required this.itemExtent,
    required this.count,
    required this.selected,
    required this.label,
    required this.onChanged,
  });

  final FixedExtentScrollController controller;
  final double itemExtent;
  final int count;
  final int selected;
  final String Function(int index) label;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyles = context.themes.textStyles;

    return CupertinoPicker(
      scrollController: controller,
      itemExtent: itemExtent,
      diameterRatio: 1.5,
      squeeze: 1.1,
      useMagnifier: false,
      backgroundColor: const Color(0x00000000),
      selectionOverlay: const SizedBox.shrink(),
      onSelectedItemChanged: onChanged,
      children: List.generate(count, (i) {
        final isSelected = i == selected;
        return Center(
          child: Text(
            label(i),
            style: isSelected
                ? textStyles.heading.sbHead20.copyWith(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w700,
                    color: colors.textColors.textStaticBlack,
                  )
                : textStyles.body.mBody20.copyWith(
                    color: colors.textColors.textGrey700,
                  ),
          ),
        );
      }),
    );
  }
}
