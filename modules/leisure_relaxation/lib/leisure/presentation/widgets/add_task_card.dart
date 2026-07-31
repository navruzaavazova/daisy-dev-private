import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

/// Карточка-подсказка в конце дашборда: иконка, описание и кнопка «Add»,
/// которая заводит новую активность.
///
/// Пока чистый UI — [onAdd] не задан, нажатие ничего не делает.
class AddTaskCard extends StatelessWidget {
  const AddTaskCard({
    super.key,
    this.onAdd,
  });

  final VoidCallback? onAdd;

  /// Градиент кнопки. В дизайн-системе этой пары пока нет — заменить на
  /// токены, когда их туда добавят.
  static const _buttonGradient = <Color>[
    Color(0xFFE8ECEB),
    Color(0xFFDFEDE4),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    final icon = Assets.icons;

    return CommonContainer(
      width: double.infinity,
      borderRadius: 20.r,
      borderColor: colors.bgColors.bgWeak50,
      bgColor: colors.button.secondary50,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 20.w,
          vertical: 23.h,
        ),
        child: Row(
          children: [
            Center(
              child: icon.relaxNote.svg(
                width: 36.w,
                height: 36.h,
                color: colors.textColors.textBrand900,
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(locale.addTask, style: textStyle.body.cDSBBody14),
                  Text(
                    locale.addTaskDescription,
                    style: textStyle.body.sfRBody12.copyWith(
                      color: colors.textColors.textDark200,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 10.w),
            GestureDetector(
              onTap: onAdd,
              behavior: HitTestBehavior.opaque,
              child: Container(
                width: 91.w,
                height: 52.h,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: _buttonGradient,
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(
                    100.r,
                  ),
                ),
                child: Text(
                  locale.add,
                  style: textStyle.body.sfMBody20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
