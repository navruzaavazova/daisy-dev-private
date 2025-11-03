import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {

  const CustomAppBar({
    super.key,
    required this.title,
    this.centerIcon,
    required this.avatar,
    required this.leftIconPress,
    required this.leftIcon,
    required this.textStyle,
    required this.appBarBg,
  });
  final String title;
  final Widget? centerIcon;
  final Widget avatar;
  final VoidCallback leftIconPress;
  final Widget leftIcon;
  final TextStyle textStyle;
  final Color appBarBg;


  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: appBarBg,
      elevation: 0,
      automaticallyImplyLeading: false,
      
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: leftIcon,
            onPressed: leftIconPress,
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                centerIcon ?? SizedBox(),
                SizedBox(
                  width: 12.w,
                ),
                Text(
                  title,
                  style: textStyle,
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
              right: 10.w,
            ),
            child: avatar,
          ),
        ],
      ),
    );
  }
}
