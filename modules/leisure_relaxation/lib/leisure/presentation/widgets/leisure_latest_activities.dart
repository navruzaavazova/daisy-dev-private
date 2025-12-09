import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:leisure_relaxation/leisure_relaxation.dart';

class LeisureLatestActivities extends StatefulWidget {
  const LeisureLatestActivities(
      {super.key, required this.onTap, required this.router});
  final VoidCallback onTap;
  final LeisureRouter router;

  @override
  State<LeisureLatestActivities> createState() =>
      _LeisureLatestActivitiesState();
}

class _LeisureLatestActivitiesState extends State<LeisureLatestActivities> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<GetActivitiesBloc>().add(
            FetchActivitiesEvent(categoryId: 4), // Leisure category
          );
    });
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.appLocale;
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;

    return BlocBuilder<GetActivitiesBloc, GetActivitiesState>(
      builder: (context, state) {
        final activities = state.activities?.results ?? [];

        if (state.status.isLoading) {
          return Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 20.h),
              child: CircularProgressIndicator(
                color: color.button.bgSecondary,
                strokeWidth: 2.5,
              ),
            ),
          );
        }

        if (state.status.isError) {
          return Padding(
            padding: EdgeInsets.all(16.w),
            child: Text(
              "Error loading data",
              style: textStyle.body.rBody12.copyWith(
                color: color.textColors.textWhite,
              ),
              textAlign: TextAlign.center,
            ),
          );
        }

        if (state.status.isSuccess && activities.isNotEmpty) {
          return Column(
            spacing: 5.h,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: TextRow(
                  leftText: locale.latestActivity,
                  rightText: locale.allActivity,
                  onTap: widget.onTap,
                ),
              ),
              ...activities.take(3).map(
                (activity) {
                  return LeisureLastActivity(
                    category: activity.subCategoryDisplay,
                    days: Formatter.shortDateFormat
                        .format(activity.startTime ?? DateTime.now()),
                    title: activity.title ?? "Activity title",
                    duration: activity.duration ?? '00:00:00',
                  );
                },
              ),
              GestureDetector(
                  onTap: () => showDialog(
                        context: context,
                        builder: (_) => AddActivity(
                          categoryId: 4,
                          back: () => widget.router.navigateToBack(context),
                        ),
                      ),
                  child: LeisureAddActivity()),
            ],
          );
        }

        // Если данных нет вообще — просто кнопка "Добавить"
        return Column(
          spacing: 5.h,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: TextRow(
                leftText: locale.latestActivity,
                rightText: locale.allActivity,
                onTap: widget.onTap,
              ),
            ),
            GestureDetector(
                onTap: () => showDialog(
                      context: context,
                      builder: (_) => AddActivity(
                        categoryId: 4,
                        back: () => widget.router.navigateToBack(context),
                      ),
                    ),
                child: LeisureAddActivity()),
          ],
        );
      },
    );
  }
}
