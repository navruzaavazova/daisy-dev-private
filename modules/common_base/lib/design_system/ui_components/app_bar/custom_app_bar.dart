import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    required this.avatar,
    required this.title,
    required this.subtitle,
    required this.titleStyle,
    required this.subtitleStyle,
    required this.appBarBg,
    this.actions = const [],
  });

  final Widget avatar;
  final String title;
  final String subtitle;
  final TextStyle titleStyle;
  final TextStyle subtitleStyle;
  final Color appBarBg;
  final List<Widget> actions;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      actionsPadding: EdgeInsets.only(right: 20.w),
      backgroundColor: appBarBg,
      elevation: 0,
      automaticallyImplyLeading: false,
      centerTitle: true,
      leadingWidth: 56.w,
      leading: Padding(
        padding: EdgeInsets.only(left: 16.w),
        child: avatar,
      ),
      title: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            subtitle,
            style: subtitleStyle,
            textAlign: TextAlign.center,
          ),
          Text(
            title,
            style: titleStyle,
            textAlign: TextAlign.center,
          ),
        ],
      ),
      actions: actions,
    );
  }
}
