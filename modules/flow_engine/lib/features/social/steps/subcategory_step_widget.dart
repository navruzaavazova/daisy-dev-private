import 'package:common_base/common_base.dart';
import 'package:flow_engine/flow_data.dart' show InputSource;
import 'package:flow_engine/step_registry.dart';
import 'package:flutter/material.dart';

class SubcategoryStepWidget extends StatelessWidget {
  const SubcategoryStepWidget({required this.ctx, super.key});

  final FlowStepContext ctx;

  static const _options = <SocialCategoryOption>[
    SocialCategoryOption(
      label: 'Family',
      icon: Icon(Icons.favorite_border),
    ),
    SocialCategoryOption(
      label: 'Parents',
      icon: Icon(Icons.family_restroom),
    ),
    SocialCategoryOption(
      label: 'Friends',
      icon: Icon(Icons.group_outlined),
    ),
    SocialCategoryOption(
      label: 'Relatives',
      icon: Icon(Icons.handshake_outlined),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final containers = context.themes.colors.containerColors;
    final textStyles = context.themes.textStyles;
    final textColors = context.themes.colors.textColors;
    final palette = <Color>[
      containers.lavender,
      containers.sage,
      containers.sky,
      containers.olive,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsets.only(top: 8.h, bottom: 28.h),
          child: Text(
            ctx.config.question,
            textAlign: TextAlign.center,
            style: textStyles.body.sfRBody26.copyWith(
              color: textColors.textBrand900,
            ),
          ),
        ),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 7.w,
            mainAxisSpacing: 7.h,
          ),
          itemCount: _options.length,
          itemBuilder: (context, index) => CategoryTile(
            option: _options[index],
            color: palette[index % palette.length],
            onTap: () => ctx.onSubmit(
              _options[index].label,
              source: InputSource.keyboard,
            ),
          ),
        ),
        SizedBox(height: 36.h),
      ],
    );
  }
}

class SocialCategoryOption {
  final String label;
  final Widget icon;

  const SocialCategoryOption({required this.label, required this.icon});
}

class CategoryTile extends StatelessWidget {
  const CategoryTile({
    required this.option,
    required this.color,
    required this.onTap,
    super.key,
  });

  final SocialCategoryOption option;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.themes.textStyles;
    final textColors = context.themes.colors.textColors;
    final radius = BorderRadius.circular(20.r);

    return Material(
      color: color,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Padding(
          padding: EdgeInsets.all(14.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    radius: 31.r,
                    backgroundColor: Colors.white.withValues(alpha: 0.45),
                    child: IconTheme(
                      data: IconThemeData(
                        color: textColors.textGrey900,
                        size: 24.sp,
                      ),
                      child: option.icon,
                    ),
                  ),
                  Icon(
                    Icons.more_horiz,
                    color: textColors.textBlack,
                    size: 20.sp,
                  ),
                ],
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(left: 4.0),
                child: Text(
                  option.label,
                  style: textStyles.body.mBody24.copyWith(
                    fontSize: 16.sp,
                    color: textColors.textBlack,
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
