import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';

class InteractionsScreen extends StatefulWidget {
  const InteractionsScreen({
    super.key,
    required this.router,
  });
  final InteractionsRouter router;

  @override
  State<InteractionsScreen> createState() => _InteractionsScreenState();
}

class _InteractionsScreenState extends State<InteractionsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<GetInteractionsBloc>().add(
          FetchInteractionsEvent(),
        );
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.familyLocale;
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
            Text(
              locale.interactions,
              style: textStyle.heading.sbHead20,
            ),
            Spacer(
              flex: 1,
            ),
          ],
        ),
      ),
      body: BlocBuilder<GetInteractionsBloc, GetInteractionsState>(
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
            final nextUrl = state.model?.next;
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
                        '${locale.allInteraction}:',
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
                        toAddEvent: () => showModalBottomSheet(
                            backgroundColor: color.bgColors.bgWarmBlack,
                            context: context,
                            builder: (_) => const CreateInteractionSheet()),
                        addEventName: locale.createInteraction,
                      ),
                    ),
                    ...(state.model?.results ?? []).map((interaction) {
                      return CommonContainer(
                        borderRadius: 15.r,
                        width: double.infinity,
                        borderColor: color.containerColors.greenBorderColor,
                        bgColor: color.containerColors.bgColor,
                        child: InteractionTile(
                          contactName: interaction.contactName,
                          emotion: interaction.emotionalStateDisplay,
                          interactionType: interaction.interactionTypeDisplay,
                          editRemoveFunc: () {},
                          comment: interaction.comment,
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
                              context.read<GetInteractionsBloc>().add(
                                    FetchInteractionsEvent(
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
                  '${locale.allInteraction}:',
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
                  toAddEvent: () => showModalBottomSheet(
                      context: context,
                      builder: (_) => const CreateInteractionSheet()),
                  addEventName: locale.createInteraction,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
