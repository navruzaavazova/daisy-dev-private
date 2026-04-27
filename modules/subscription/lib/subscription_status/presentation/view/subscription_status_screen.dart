import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:subscription/subscription.dart';

class SubscriptionStatusScreen extends StatefulWidget {
  const SubscriptionStatusScreen({
    super.key,
    required this.router,
  });
  final SubscriptionStatusRouter router;

  @override
  State<SubscriptionStatusScreen> createState() =>
      _SubscriptionStatusScreenState();
}

class _SubscriptionStatusScreenState extends State<SubscriptionStatusScreen> {
  @override
  void initState() {
    super.initState();
    context.read<SubscriptionStatusBloc>().add(
          SetSubscriptionStatusEvent(),
        );
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final locale = context.appLocale;
    final textStyle = context.themes.textStyles;
    return Scaffold(
      backgroundColor: color.bgColors.bgWarmBlack,
      appBar: AppBar(
        foregroundColor: color.button.bgSecondary,
        backgroundColor: color.bgColors.bgWarmBlack,
        title: UnderlineText(
          underlined: '',
          plain: '${locale.subscription} ',
          textStyle: textStyle.body.mBody32,
          underlineOnLeft: false,
        ),
      ),
      body: BlocBuilder<SubscriptionStatusBloc, SubscriptionStatusState>(
          builder: (_, state) {
        if (state.status.isLoading) {
          return Center(
            child: CircularProgressIndicator(
              color: color.button.bgSecondary,
            ),
          );
        } else if (state.status.isError) {
          return Center(
            child: Padding(
              padding: EdgeInsets.all(20.0),
              child: Text(
                locale.somethingWentWrong,
                style: textStyle.body.mBody24.copyWith(
                  color: color.button.bgSecondary,
                ),
              ),
            ),
          );
        }
        return (state.subscriptionStatus?.subStatus ==
                    SubscriptionStatus.inactive ||
                state.subscriptionStatus?.subStatus ==
                    SubscriptionStatus.canceled)
            ? SubscriptionFree(
                upgradePlanFunc: () =>
                    widget.router.navigateToUpgradePlan(context),
              )
            : SubscriptionPro(
                navigateToHome: () => widget.router
                    .navigateToHome(context: context, skipVerify: true),
                back: () => widget.router.back(context),
                expirationDate: state.subscriptionStatus?.currentPeriodEnd,
              );
      }),
    );
  }
}
