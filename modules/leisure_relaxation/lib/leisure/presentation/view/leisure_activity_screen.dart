import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

class LeisureActivityScreen extends StatefulWidget {
  const LeisureActivityScreen({
    super.key,
    required this.router,
  });
  final LeisureActivityRouter router;

  @override
  State<LeisureActivityScreen> createState() => _LeisureActivityScreenState();
}

class _LeisureActivityScreenState extends State<LeisureActivityScreen> {
  ActivityFilter _filter = ActivityFilter.all;

  void _onFilterChanged(ActivityFilter filter) {
    if (_filter == filter) return;
    setState(() => _filter = filter);
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final locale = context.appLocale;

    return Scaffold(
      backgroundColor: color.bgColors.bgWeak50,
      appBar: MainTopBar(
        title: locale.relaxation,
        isNotificationEnabled: true,
        onBackPressed: () => widget.router.navigateToBack(context),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 16.h),
            ActivitiesFilterBar(
              selected: _filter,
              onChanged: _onFilterChanged,
              padding: EdgeInsets.symmetric(horizontal: 20.w),
            ),
            SizedBox(height: 16.h),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  left: 20.w,
                  right: 20.w,
                  bottom: 22.h,
                ),
                child: LeisureActivities(
                  filter: _filter,
                  paginated: true,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
