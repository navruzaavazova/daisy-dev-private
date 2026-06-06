import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class ServiceCard extends StatefulWidget {
  const ServiceCard({
    required this.onDelete,
    required this.watchName,
    required this.watchModel,
    this.onAddAccount,
    this.onSyncToggle,
    this.isSynced = false,
    super.key,
  });

  final VoidCallback onDelete;
  final String watchName;
  final String watchModel;
  final VoidCallback? onAddAccount;
  final VoidCallback? onSyncToggle;
  final bool isSynced;

  @override
  State<ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<ServiceCard> {
  double offset = 0;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final locale = context.healthLocale;
    final textStyle = context.themes.textStyles;
    final icon = Assets.icons;

    return GestureDetector(
      onHorizontalDragUpdate: (details) {
        if (widget.onAddAccount != null) return;

        setState(() {
          offset += details.delta.dx;

          if (offset > 0) offset = 0;
          if (offset < -120) offset = -120;
        });
      },
      onHorizontalDragEnd: (details) {
        if (widget.onAddAccount != null) return;

        if (offset < -80) {
          widget.onDelete();
        }

        setState(() {
          offset = 0;
        });
      },
      child: SizedBox(
        width: double.infinity,
        height: 90.h,
        child: Stack(
          children: [
            if (widget.onAddAccount == null)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    color: color.button.primary500,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  alignment: Alignment.centerRight,
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                  ),
                  child: icon.icTrashBin.svg(
                    width: 24.w,
                    height: 24.h,
                    color: color.button.bgSecondary,
                  ),
                ),
              ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              transform: Matrix4.translationValues(
                offset,
                0,
                0,
              ),
              child: CommonContainer(
                width: double.infinity,
                height: 90.h,
                borderRadius: 20.r,
                borderColor: color.button.bgSub,
                bgColor: color.button.bgSub,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 21.w,
                    vertical: 22.h,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 5.h,
                        children: [
                          Text(
                            widget.watchName,
                            style: textStyle.body.sfSBBody16.copyWith(
                              color: color.textColors.textBlack.withValues(
                                alpha: 0.6,
                              ),
                            ),
                          ),
                          Text(
                            widget.watchModel,
                            style: textStyle.body.sfRBody12.copyWith(
                              color: color.textColors.textGray600,
                            ),
                          ),
                        ],
                      ),
                      if (widget.onSyncToggle != null)
                        GlowingButton(
                          onPressed: widget.onSyncToggle!,
                          borderRadius: 100.r,
                          height: 32.h,
                          width: 102.w,
                          glassColor: color.bgColors.bgBlack.withValues(alpha: 0.05),
                          child: Center(
                            child: Text(
                              widget.isSynced ? locale.syncOff : locale.syncOn,
                              style: textStyle.body.sfSBBody12,
                            ),
                          ),
                        )
                      else if (widget.onAddAccount == null)
                        Text(
                          locale.accountLinked,
                          style: textStyle.body.sfSBBody12.copyWith(
                            color: color.textColors.textBlack.withValues(
                              alpha: 0.6,
                            ),
                          ),
                        )
                      else
                        GlowingButton(
                          onPressed: widget.onAddAccount!,
                          borderRadius: 100.r,
                          height: 32.h,
                          width: 102.w,
                          glassColor: color.bgColors.bgBlack.withValues(alpha: 0.05),
                          child: Center(
                            child: Text(
                              locale.addAccount,
                              style: textStyle.body.sfSBBody12,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
