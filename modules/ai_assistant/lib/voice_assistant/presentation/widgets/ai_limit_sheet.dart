import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// Шит «лимит ИИ исчерпан»: объясняет, почему Дейзи перестала отвечать, и
/// уводит на пейвол.
///
/// Виджет ничего не решает — только два колбэка. Пейвол живёт в модуле
/// подписки, до которого ai_assistant не дотягивается; вызывает его хост.
class AiLimitSheet extends StatelessWidget {
  const AiLimitSheet({
    super.key,
    required this.onUpgrade,
    required this.onDismiss,
    this.serverMessage,
  });

  final VoidCallback onUpgrade;
  final VoidCallback onDismiss;

  /// Копия бэка, когда он её прислал: он знает, какой именно лимит упёрся и
  /// когда отпустит, — это точнее нашего общего текста.
  final String? serverMessage;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.aiLocale;
    final icon = Assets.icons;

    final description = serverMessage?.trim();

    return SafeArea(
      top: false,
      // Внешний отступ — карточка «висит» над краями экрана, как диалог.
      child: Padding(
        padding: EdgeInsets.fromLTRB(11.w, 0, 11.w, 11.h),
        child: Container(
          decoration: BoxDecoration(
            color: color.bgColors.bgSub,
            borderRadius: BorderRadius.circular(35.r),
          ),
          padding: EdgeInsets.fromLTRB(24.w, 16.h, 24.w, 13.h),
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
                          locale.aiLimitTitle,
                          style: textStyle.body.cDSBBody18.copyWith(
                            color: color.textColors.textGrey800,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          locale.aiLimitSubtitle,
                          style: textStyle.body.sfRBody12.copyWith(
                            color: color.textColors.textGrey900,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: onDismiss,
                    child: CommonContainer(
                      borderRadius: 26.5.r,
                      borderColor: color.button.bgSecondary,
                      bgColor: color.button.bgSub,
                      width: 40.w,
                      height: 40.w,
                      child: Padding(
                        padding: const EdgeInsets.all(11),
                        child: icon.workClose.svg(
                          width: 18.w,
                          height: 18.h,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              Text(
                description != null && description.isNotEmpty ? description : locale.aiLimitDescription,
                style: textStyle.body.sfRBody16.copyWith(
                  color: color.textColors.textSub600,
                ),
              ),
              SizedBox(height: 28.h),
              CustomButton(
                onPressed: onUpgrade,
                borderRadius: 40.r,
                buttonColor: color.button.bgDark200,
                height: 71.h,
                width: double.infinity,
                child: Center(
                  child: Text(
                    locale.aiLimitUpgradeCta,
                    style: textStyle.body.sfMBody20.copyWith(
                      color: color.textColors.textWhite,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              TextButton(
                onPressed: onDismiss,
                child: Text(
                  locale.aiLimitDismiss,
                  style: textStyle.body.sfRBody14.copyWith(
                    color: color.textColors.textSub600,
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

/// Показывает [AiLimitSheet]. Возвращает true, если пользователь захотел Pro.
Future<bool> showAiLimitSheet(
  BuildContext context, {
  String? serverMessage,
}) async {
  final wantsUpgrade = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    // Прозрачный фон и никакого shape: карточка со скруглениями и отступами
    // рисуется внутри самого шита — иначе он прилипнет к краям.
    backgroundColor: Colors.transparent,
    builder: (sheetContext) => AiLimitSheet(
      serverMessage: serverMessage,
      onUpgrade: () => Navigator.of(sheetContext).pop(true),
      onDismiss: () => Navigator.of(sheetContext).pop(false),
    ),
  );
  return wantsUpgrade ?? false;
}
