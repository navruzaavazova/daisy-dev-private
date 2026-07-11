import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:subscription/subscription.dart';

class UpgradePlanScreen extends StatefulWidget {
  const UpgradePlanScreen({super.key, required this.router});
  final UpgradePlanRouter router;

  @override
  State<UpgradePlanScreen> createState() => _UpgradePlanScreenState();
}

class _UpgradePlanScreenState extends State<UpgradePlanScreen> {
  @override
  void initState() {
    super.initState();
    context.read<SubscriptionPlanBloc>().add(
          SetSubscriptionPlanEvent(),
        );
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    // final icon = Assets.icons;
    return Scaffold(
      backgroundColor: color.bgColors.bgSub,
      appBar: MainTopBar(
        title: locale.membership,
      ),
      body: Padding(
        padding: EdgeInsets.only(
          bottom: 25.h,
          left: 32.w,
          right: 20.w,
        ),
        child: BlocBuilder<SubscriptionPlanBloc, SubscriptionPlanState>(builder: (_, state) {
          if (state.status.isSuccess) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                OpportunityContainer(),
                Spacer(),
                SwipeToConfirmButton(
                  onConfirmed: () {
                    showModalBottomSheet(
                      isScrollControlled: true,
                      backgroundColor: color.bgColors.bgWarmBlack,
                      context: context,
                      builder: (_) => CreateSubscriptionWidget(
                        router: widget.router,
                      ),
                    );
                  },
                  label: locale.upgradeToPro,
                  isLoading: state.status.isLoading,
                ),
                Text(
                  locale.agreement,
                  style: textStyle.body.rBody11,
                  textAlign: TextAlign.center,
                ),
              ],
            );
          } else if (state.status.isError) {
            return Text('Error with loading data');
          }
          return CircularProgressIndicator(
            color: color.button.bgSecondary,
          );
        }),
      ),
    );
  }
}
