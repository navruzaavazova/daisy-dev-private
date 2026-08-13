import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class SaveTimeGraphs extends StatelessWidget {
  const SaveTimeGraphs({
    super.key,
    required this.savedTime,
    required this.unit,
    required this.savedLabel,
    required this.asOfText,
    this.percentage,
  });

  final String savedTime;
  final String unit;

  /// `null` — процент посчитать нельзя (например, прошлый период пустой),
  /// тогда бейдж не показываем.
  final String? percentage;
  final String savedLabel;
  final String asOfText;

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles.body;
    final colors = context.themes.colors;
    final image = Assets.images;
    return CommonContainer(
      clipContent: true,
      height: 134.h,
      width: double.infinity,
      borderRadius: 12.r,
      borderColor: colors.containerColors.purple50,
      bgColor: colors.containerColors.purple30.withValues(
        alpha: 0.2,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Spacer(
            flex: 1,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 4.w,
            children: [
              // Гибкий: строка собирается из локализованных кусков и на узком
              // экране легко перерастает ширину карточки.
              Flexible(
                child: Text(
                  "$savedTime $savedLabel $unit",
                  style: textStyle.cDMBody24,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (percentage != null)
                CommonContainer(
                  borderRadius: 4.r,
                  borderColor: colors.colorTransparent.transparent,
                  bgColor: colors.containerColors.green100,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 4.w,
                      vertical: 2.h,
                    ),
                    child: Center(
                      child: Text(
                        "$percentage%",
                        style: textStyle.mBody12.copyWith(
                          color: colors.textColors.textGreen300,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          Text(
            asOfText,
            style: textStyle.cDRBody16.copyWith(
              color: colors.textColors.textGray400,
            ),
          ),
          Spacer(
            flex: 1,
          ),
          Expanded(
            flex: 3,
            child: image.relaxStats.image(
              width: double.infinity,
              fit: BoxFit.fitWidth,
              alignment: Alignment.topCenter,
            ),
          ),
        ],
      ),
    );
  }
}
