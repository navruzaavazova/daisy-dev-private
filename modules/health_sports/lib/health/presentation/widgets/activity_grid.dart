import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class ActivityGrid extends StatefulWidget {
  const ActivityGrid({
    super.key,
    this.toCreateActivity,
    required this.router,
  });

  final VoidCallback? toCreateActivity;
  final HealthRouter router;

  @override
  State<ActivityGrid> createState() => _ActivityGridState();
}

class _ActivityGridState extends State<ActivityGrid> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<GetActivitiesBloc>().add(
            FetchActivitiesEvent(
              categoryId: 2,
            ),
          );
    });
  }

  String safeValueToString(dynamic value) {
    if (value == null) return '';
    if (value is num) return value.toStringAsFixed(1);
    return value.toString();
  }

  @override
  Widget build(BuildContext context) {
    final asset = Assets.icons;
    final locale = context.healthLocale;
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;

    return BlocBuilder<GetActivitiesBloc, GetActivitiesState>(
      builder: (context, state) {

        // --- Ошибка ---
        if (state.status.isError) {
          return SliverToBoxAdapter(
            child: Center(
              child: Column(
                spacing: 35.h,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  asset.unhappyMainIcon.svg(height: 118.h, width: 115.w),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Text(
                      "something went wrong", // TODO: локализовать
                      style: textStyle.body.mBody24,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        // --- Загрузка ---
        if (state.status.isLoading) {
          return SliverToBoxAdapter(
            child: Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 60.h),
                child: CircularProgressIndicator(
                  color: color.button.bgSecondary,
                ),
              ),
            ),
          );
        }

        // --- Успех ---
        if (state.status.isSuccess) {
          final now = DateTime.now();
          final todayStart = DateTime(now.year, now.month, now.day);
          final todayEnd = todayStart.add(const Duration(days: 1));
          final activities =
              (state.activities?.results ?? []).where((activity) {
            final start = activity.startTime ?? DateTime.now();
            final end = activity.endTime ?? DateTime.now();
            return start.isBefore(todayEnd) && end.isAfter(todayStart);
          }).toList();

          if (activities.isEmpty) {
            return SliverToBoxAdapter(
              child: Center(
                child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 40.h),
                    child: Column(
                      children: [
                        GestureDetector(
                          onTap: widget.toCreateActivity,
                          child: const AddHealthActivity(),
                        ),
                        Text(
                          'No activities found', // TODO: локализовать
                          style: textStyle.body.sbBody16,
                        ),
                      ],
                    )),
              ),
            );
          }

          return SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                if (index == activities.length) {
                  final nextUrl = state.activities?.next;
                  int? nextPage;

                  if (nextUrl != null) {
                    final uri = Uri.parse(nextUrl);
                    final pageParam = uri.queryParameters['page'];
                    if (pageParam != null) {
                      nextPage = int.tryParse(pageParam);
                    }
                  }

                  if (nextPage != null) {
                    return GestureDetector(
                      onTap: () {
                        context.read<GetActivitiesBloc>().add(
                              FetchActivitiesEvent(
                                categoryId:
                                    2, // или widget.categoryId, если параметр есть
                                page: nextPage,
                              ),
                            );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: color.containerColors.bgColor,
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                              color: color.containerColors.greenBorderColor),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'Load more',
                          style: textStyle.body.sbBody16.copyWith(
                            color: color.textColors.textDarkPastelGreen,
                          ),
                        ),
                      ),
                    );
                  } else {
                    // если nextPage == null, значит подгружать нечего
                    return GestureDetector(
                      onTap: widget.toCreateActivity,
                      child: const AddHealthActivity(),
                    );
                  }
                }
                final activity = activities[index];
                final healthRecords = activity.healthRecords ?? [];

                return GestureDetector(
                  onTap: () => widget.router.navigateToHealthRecords(
                      context: context,
                      activityId: activity.id,
                      user: activity.user),
                  child: HealthActivity(
                    title: activity.title ?? locale.basicRun,
                    icon: asset.runIcon.svg(width: 9.w, height: 12.h),
                    duration: activity.duration ?? '00:23:54',
                    detail1: healthRecords.isNotEmpty
                        ? HealthActivityDetail(
                            firstBig: true,
                            firstText:
                                safeValueToString(healthRecords[0].value),
                            secondText: healthRecords[0].unit,
                          )
                        : HealthActivityDetail(
                            firstBig: true,
                            firstText: "No health data",
                            secondText: "",
                          ),
                    detail2: healthRecords.length > 1
                        ? HealthActivityDetail(
                            firstBig: true,
                            firstText:
                                safeValueToString(healthRecords[1].value),
                            secondText: healthRecords[1].unit,
                          )
                        : null,
                    detail3: healthRecords.length > 2
                        ? HealthActivityDetail(
                            firstBig: true,
                            firstText:
                                safeValueToString(healthRecords[2].value),
                            secondText: healthRecords[2].unit,
                          )
                        : null,
                  ),
                );
              },
              childCount: activities.length + 1,
            ),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 11,
              crossAxisSpacing: 11,
              childAspectRatio: 1.6,
            ),
          );
        }

        // --- fallback ---
        return SliverToBoxAdapter(
          child: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 60.h),
              child: CircularProgressIndicator(
                color: color.button.bgSecondary,
              ),
            ),
          ),
        );
      },
    );
  }
}
