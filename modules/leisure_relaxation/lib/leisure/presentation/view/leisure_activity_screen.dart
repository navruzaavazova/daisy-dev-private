import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

class LeisureActivityScreen extends StatelessWidget {
  const LeisureActivityScreen({
    super.key,
    required this.router,
  });
  final LeisureActivityRouter router;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final asset = Assets.icons;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    return Scaffold(
      backgroundColor: color.bgColors.bgDeepJungleGreen,
      appBar: CustomAppBar(
        title: locale.leisure,
        avatar: CustomAvatar(
          onTap: () => router.navigateToProfile(context),
          borderColor: color.button.greenBorder.withValues(alpha: 0.7),
          size: 24.h,
          borderWidth: 2,
          imageUrl:
              'https://images.unsplash.com/photo-1575936123452-b67c3203c357?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8aW1hZ2V8ZW58MHx8MHx8fDA%3D',
        ),
        leftIconPress: () => router.navigateToBack(context),
        leftIcon: asset.backMain.svg(width: 17, height: 16),
        textStyle: textStyle.heading.sbHead20,
        appBarBg: color.bgColors.bgWarmBlack,
        centerIcon: asset.moneyIcon.svg(
          width: 21.w,
          height: 21.h,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 25.h,
          horizontal: 10.w,
        ),
        child: Column(
          spacing: 10.h,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 13.w),
              child: Text(
                "${locale.allActivity}:",
                style: textStyle.body.sbBody14,
              ),
            ),
            LeisureActivity(
              category: 'Active rest (20%)',
              days: '1 hour',
              title: 'A walk in the park',
              hour: '01',
              minute: '12',
              seconds: '32',
              onTap: () {},
              description: 'I had a wonderful walk in the park, I rebooted',
            ),
            LeisureActivity(
                category: 'Passive rest (60%)',
                days: '1 hour',
                title: 'Watched YouTube',
                hour: '01',
                minute: '12',
                seconds: '32',
                onTap: () {},
                description: 'I was so exhausted and tired that I just wanted to watch a video about car restoration'),
            LeisureActivity(
                category: 'Active rest (20%)',
                days: '1 hour',
                title: 'A walk in the park',
                hour: '01',
                minute: '12',
                seconds: '32',
                onTap: () {},
                description: 'I had a wonderful walk in the park, I rebooted'),
          ],
        ),
      ),
    );
  }
}
