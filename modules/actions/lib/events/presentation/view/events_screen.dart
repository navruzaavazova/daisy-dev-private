import 'package:actions/actions.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({
    required this.router,
    required this.categoryId,
    required this.categoryName,
    super.key,
  });

  final EventsRouter router;
  final int categoryId;
  final String categoryName;

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<GetEventsListBloc>().add(
          FetchEventsListEvent(
            category: "${widget.categoryId}",
            page: 1,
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
              onTap: () => widget.router.navigateToBack(context),
              child: asset.chevronLeft.svg(
                width: 17.w,
                height: 16.h,
              ),
            ),
            Spacer(
              flex: 1,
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
      body: BlocBuilder<GetEventsListBloc, GetEventsListState>(
        builder: (context, state) {
          state.eventsList?.next;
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
            final fetchEvent = context.read<GetEventsListBloc>();
            final nextUrl = state.eventsList?.next;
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
                      padding: EdgeInsets.only(left: 15.w),
                      child: Text(
                        '${locale.allEvent}:',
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
                          addEventName: locale.addEvent,
                          toAddEvent: () {
                            widget.router
                                .navigateToAddEvent(
                              categoryId: widget.categoryId,
                              context: context,
                            )
                                .then((_) {
                              fetchEvent.add(
                                FetchEventsListEvent(
                                  category: "${widget.categoryId}",
                                  page: 1,
                                ),
                              );
                            });
                          }),
                    ),

                    // Основной список
                    ...(state.eventsList?.results ?? []).map((event) {
                      return GestureDetector(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (_) => Dialog(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              backgroundColor: color.bgColors.bgWarmBlack,
                              child: ActionInfo(
                                title: event.title ?? 'Title',
                                description: event.description,
                                startTime: event.startTime ?? DateTime.now(),
                                endTime: event.endTime ?? DateTime.now(),
                                category: event.categoryDisplay ?? "Category",
                                subCategory:
                                    event.subCategoryDisplay ?? "Sub Category",
                                status: event.statusDisplay ?? "Completed",
                                duration: event.duration ?? "00:00:00",
                                back: () =>
                                    widget.router.navigateToBack(context),
                              ),
                            ),
                          );
                        },
                        child: CommonContainer(
                          borderRadius: 15.r,
                          width: double.infinity,
                          borderColor: color.containerColors.greenBorderColor,
                          bgColor: color.containerColors.bgColor,
                          child: EventTile(
                            hasActivity: event.hasActivity ?? false,
                            editRemove: locale.editRemove,
                            title: event.title ?? "title",
                            description: event.description ?? "description",
                            toCreateActivity: () => showDialog(
                              context: context,
                              builder: (_) => AddActivity(
                                categoryId: widget.categoryId,
                                eventId: event.id,
                                back: () =>
                                    widget.router.navigateToBack(context),
                              ),
                            ),
                            endTime: event.endTime,
                            category:
                                event.subCategoryDisplay ?? "Sub category",
                            status: event.statusDisplay ?? "status",
                            toEditRemoveEvent: () => showDialog(
                              context: context,
                              builder: (_) => EditEvent(
                                categoryId: widget.categoryId,
                                eventId: EventId(id: event.id ?? 1),
                                customEventId: event.customEventId ?? 'fsvdvs',
                                title: event.title ?? "",
                                source: event.source ?? "",
                                description: event.description ?? "",
                                startTime: event.startTime ?? DateTime.now(),
                                ednTime: event.endTime ?? DateTime.now(),
                                subCategory: event.subCategory ?? 1,
                                isSyncWithAppleCalendar:
                                    event.isSyncedWithAppleCalendar ?? false,
                                status: event.status ?? "",
                                back: () =>
                                    widget.router.navigateToBack(context),
                                toWork: () =>
                                    widget.router.navigateToWork(context),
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
                              fetchEvent.add(
                                FetchEventsListEvent(
                                  category: "${widget.categoryId}",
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
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 10.h,
            children: [
              Padding(
                padding: EdgeInsets.only(
                  left: 15.w,
                ),
                child: Text(
                  '${locale.allEvent}:',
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
                  addEventName: locale.addEvent,
                  toAddEvent: () => widget.router.navigateToAddEvent(
                    categoryId: widget.categoryId,
                    context: context,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
