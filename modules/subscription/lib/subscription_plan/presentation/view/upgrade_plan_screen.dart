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
    final icon = Assets.icons;
    return Scaffold(
      backgroundColor: color.bgColors.bgWarmBlack,
      appBar: AppBar(
        backgroundColor: color.bgColors.bgWarmBlack,
        automaticallyImplyLeading: false,
        title: GestureDetector(
          onTap: () => widget.router.navigateToBack(context),
          child: icon.backMain.svg(),
        ),
        centerTitle: false,
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.only(
            bottom: 25.h,
            left: 20.w,
            right: 20.w,
          ),
          child: BlocBuilder<SubscriptionPlanBloc, SubscriptionPlanState>(
              builder: (_, state) {
            if (state.status.isSuccess) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  icon.happyMainIcon.svg(
                    width: 118.w,
                    height: 115.h,
                  ),
                  Text(
                    locale.upgradeToPro,
                    style: textStyle.body.mBody32,
                  ),
                  CommonContainer(
                    width: 240.w,
                    borderRadius: 15.r,
                    borderColor:
                        color.containerColors.greenBorderColor.withValues(
                      alpha: 0.7,
                    ),
                    bgColor: color.containerColors.bgColor,
                    child: OpportunityContainer(),
                  ),
                  CustomButton(
                    onPressed: () {
                      showModalBottomSheet(
                        isScrollControlled: true,
                        backgroundColor: color.bgColors.bgWarmBlack,
                        context: context,
                        builder: (_) => CreateSubscriptionWidget(
                          router: widget.router,
                        ),
                      );
                    },
                    borderRadius: 15.r,
                    buttonColor: color.button.bgPrimary,
                    height: 48.h,
                    width: double.infinity,
                    child: Text(
                      '${locale.subscribeFor} \$${((state.plans?.pro.amount ?? 500) / 100).toStringAsFixed(2)}',
                      style: textStyle.body.mBody20.copyWith(
                        color: color.textColors.textWarmBlack,
                      ),
                    ),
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
      ),
    );
  }
}
