import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';

class RecentInteractionsList extends StatefulWidget {
  const RecentInteractionsList({super.key});

  @override
  State<RecentInteractionsList> createState() => _RecentInteractionsListState();
}

class _RecentInteractionsListState extends State<RecentInteractionsList> {
  @override
  void initState() {
    super.initState();
    context.read<GetInteractionsBloc>().add(
          const FetchInteractionsEvent(),
        );
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.familyLocale;
    final textStyle = context.themes.textStyles;
    const cardHeight = 48.0;
    const cardOffset = 18.0;
    const rightShort = 62.0;

    return BlocBuilder<GetInteractionsBloc, GetInteractionsState>(
      builder: (context, state) {
        if (state.status.isError) {
          return Center(
            child: Text(
              'Failed to load interactions',
              style: textStyle.body.sbBody14,
            ),
          );
        }

        if (state.status.isSuccess) {
          final interactions = state.model?.results ?? [];

          final interactionLength = interactions.length;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(left: 8.w, bottom: 12.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      locale.resentInteractions,
                      style: textStyle.body.sbBody14,
                    ),
                    GestureDetector(
                      onTap: () {
                        showModalBottomSheet(
                          backgroundColor:
                              context.themes.colors.bgColors.bgWarmBlack,
                          context: context,
                          builder: (context) {
                            return const CreateInteractionSheet();
                          },
                        );
                      },
                      child: Text(
                        locale.addInteraction,
                        style: textStyle.body.rBody14.copyWith(
                          decoration: TextDecoration.underline,
                          decorationColor:
                              context.themes.colors.textColors.textWhite,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (interactions.isEmpty)
                Center(
                  child: Text(
                    locale.addInteractionDisplayHere,
                    style: textStyle.body.rBody14.copyWith(
                      color: context.themes.colors.textColors.textWhite,
                    ),
                  ),
                ),
              SizedBox(
                height: cardHeight + (interactionLength - 1) * cardOffset,
                child: Stack(
                  children: List.generate(interactionLength, (index) {
                    final double offset =
                        (interactionLength - index - 1) * cardOffset;
                    final double opacity =
                        index == interactionLength - 1 ? 1.0 : 0.6;

                    final bool isTop = index == interactionLength - 1;

                    return Positioned(
                      top: offset,
                      left: 0,
                      right: 0,
                      child: Padding(
                        padding: EdgeInsets.only(
                          right: isTop
                              ? 0
                              : rightShort * (interactionLength - index - 1),
                          left: isTop ? 0 : 4.w,
                        ),
                        child: Opacity(
                          opacity: opacity,
                          child: EventCard(
                            names: interactions[index].contactName,
                            emotion: interactions[index].emotionalStateDisplay,
                            interactionType:
                                interactions[index].interactionTypeDisplay,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ],
          );
        }

        return Center(
          child: CircularProgressIndicator(
            color: context.themes.colors.button.bgSecondary,
          ),
        );
      },
    );
  }
}
