import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class ActivitiesScreen extends StatefulWidget {
  const ActivitiesScreen({
    super.key,
    required this.router,
    required this.categoryId,
    required this.categoryName,
  });

  final ActivitiesRouter router;
  final int categoryId;
  final String categoryName;

  @override
  State<ActivitiesScreen> createState() => _ActivitiesScreenState();
}

class _ActivitiesScreenState extends State<ActivitiesScreen> {
  @override
  void initState() {
    super.initState();
    context.read<GetActivitiesBloc>().add(
          FetchActivitiesEvent(
            categoryId: widget.categoryId,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.actionLocale;
    final asset = Assets.icons;
    return Scaffold(
      backgroundColor: color.bgColors.bgDeepJungleGreen,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: color.bgColors.bgWarmBlack,
        title: Row(
          children: [
            GestureDetector(
              onTap: () => widget.router.back(context),
              child: asset.chevronLeft.svg(
                width: 17.w,
                height: 16.h,
              ),
            ),
            Spacer(
              flex: 1,
            ),
            asset.workIcon.svg(
              width: 20.w,
              height: 16.h,
            ),
            Padding(
              padding: EdgeInsets.only(left: 12.w),
              child: Text(
                widget.categoryName,
                style: textStyle.heading.sbHead20,
              ),
            ),
            Spacer(
              flex: 1,
            ),
          ],
        ),
      ),
      body: BlocBuilder<GetActivitiesBloc, GetActivitiesState>(
          builder: (context, state) {
        if (state.status.isLoading) {
          return Center(
            child: CircularProgressIndicator(
              color: color.button.bgSecondary,
            ),
          );
        } else if (state.status.isError) {
          return Center(
            child: Column(
              spacing: 35.h,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                asset.unhappyMainIcon.svg(
                  height: 118.h,
                  width: 115.w,
                ),
                Padding(
                  padding: EdgeInsetsGeometry.symmetric(
                    horizontal: 20.w,
                  ),
                  child: Text(
                    locale.failed,
                    style: textStyle.body.mBody24,
                  ),
                ),
              ],
            ),
          );
        } else if (state.status.isSuccess) {
          final activities = state.activities?.results ?? [];
          final nextUrl = state.activities?.next;
          int? nextPage;

          if (nextUrl != null) {
            final uri = Uri.parse(nextUrl);
            final pageParam = uri.queryParameters['page'];
            if (pageParam != null) {
              nextPage = int.tryParse(pageParam);
            }
          }
          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(
                top: 22.h,
                left: 10.w,
                right: 10.w,
                bottom: 10.h,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 10.h,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      left: 15.w,
                    ),
                    child: Text(
                      '${locale.allActivity}:',
                      style: textStyle.body.sbBody16,
                    ),
                  ),
                  CommonContainer(
                    borderRadius: 15.r,
                    height: 80.h,
                    width: double.infinity,
                    borderColor: color.containerColors.greenBorderColor,
                    bgColor: color.containerColors.bgColor,
                    child: AddEventTile(
                      addEventName: locale.addActivity,
                      toAddEvent: () => showDialog(
                        context: context,
                        builder: (_) => AddActivity(
                          categoryId: widget.categoryId,
                          back: () => widget.router.back(context),
                        ),
                      ).then((_) {
                        context.read<GetActivitiesBloc>().add(
                              FetchActivitiesEvent(
                                categoryId: widget.categoryId,
                              ),
                            );
                      }),
                    ),
                  ),
                  if (activities.isEmpty) ...[
                    Center(
                      child: Column(
                        spacing: 20.h,
                        children: [
                          SizedBox(
                            height: 40.h,
                          ),
                          asset.mainIcon.svg(
                            height: 118.h,
                            width: 115.w,
                          ),
                          Text(
                            'No activities yet',
                            style: textStyle.body.sbBody32,
                          ),
                        ],
                      ),
                    ),
                  ],
                  ...(activities).map((activity) {
                    return GestureDetector(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (_) => Dialog(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16)),
                            backgroundColor: color.bgColors.bgWarmBlack,
                            child: ActionInfo(
                              title: activity.title ?? '',
                              startTime: activity.startTime ?? DateTime.now(),
                              endTime: activity.endTime ?? DateTime.now(),
                              category: activity.categoryDisplay,
                              subCategory: activity.subCategoryDisplay,
                              status: activity.statusDisplay,
                              duration: activity.duration ?? '0:00:00',
                              back: () => widget.router.back(
                                context,
                              ),
                            ),
                          ),
                        );
                      },
                      child: CommonContainer(
                        borderRadius: 15.r,
                        width: double.infinity,
                        borderColor: color.containerColors.greenBorderColor,
                        bgColor: color.containerColors.bgColor,
                        child: ActivityTile(
                          editRemove: locale.editRemove,
                          title: activity.title ?? '',
                          duration: activity.duration ?? '0:00:00',
                          category: activity.subCategoryDisplay,
                          status: activity.statusDisplay,
                          endDate: activity.endTime ?? DateTime.now(),
                          endTime: locale.endDate,
                          toEditRemoveEvent: () => showDialog(
                            context: context,
                            builder: (_) => EditActivity(
                              toActivities: () =>
                                  widget.router.navigateToWork(context),
                              activityId: ActivityId(
                                id: activity.id,
                              ),
                              eventId: activity.event,
                              title: activity.title ?? '',
                              startTime: activity.startTime ?? DateTime.now(),
                              ednTime: activity.endTime ?? DateTime.now(),
                              categoryId: widget.categoryId,
                              subCategory: activity.subCategory,
                              status: activity.status,
                              back: () => widget.router.back(
                                context,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                  if (nextPage != null)
                    Center(
                      child: Padding(
                        padding: EdgeInsets.only(
                          top: 12.h,
                        ),
                        child: CustomButton(
                          width: 134.w,
                          height: 37.h,
                          borderRadius: 8.r,
                          borderColor: color.button.bgPrimary,
                          buttonColor: color.button.bgPrimary,
                          onPressed: () {
                            context.read<GetActivitiesBloc>().add(
                                  FetchActivitiesEvent(
                                    categoryId: widget.categoryId,
                                    page: nextPage,
                                  ),
                                );
                          },
                          child: Text(
                            locale.loadMore,
                            style: textStyle.body.sbBody16,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        }

        return SizedBox();
      }),
    );
  }
}
