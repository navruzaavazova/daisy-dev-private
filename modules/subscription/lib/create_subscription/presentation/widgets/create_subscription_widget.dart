import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:subscription/subscription.dart';

class CreateSubscriptionWidget extends StatefulWidget {
  const CreateSubscriptionWidget({
    required this.router,
    this.module = const CreateSubscriptionDiModule(),
    this.amount,
    super.key,
  });

  final int? amount;
  final UpgradePlanRouter router;

  final CreateSubscriptionDiModule module;

  @override
  State<CreateSubscriptionWidget> createState() =>
      _CreateSubscriptionWidgetState();
}

class _CreateSubscriptionWidgetState extends State<CreateSubscriptionWidget> {
  @override
  void initState() {
    super.initState();
    Stripe.publishableKey = stripePublishableKey;
    Stripe.merchantIdentifier = merchantId;
    applySet();
  }

  Future<void> applySet() async {
    await Stripe.instance.applySettings();
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    final icon = Assets.icons;
    return DiScopeWidget(
      module: widget.module,
      child: BlocDisposer<CreateSubscriptionBloc>(
          create: (context) => widget.module.get<CreateSubscriptionBloc>(),
          builder: (_, bloc) {
            return BlocProvider<CreateSubscriptionBloc>(
              create: (_) => bloc,
              child:
                  BlocConsumer<CreateSubscriptionBloc, CreateSubscriptionState>(
                listenWhen: (previous, current) =>
                    previous.cardPayStatus != current.cardPayStatus,
                listener: (context, state) {
                  if (state.cardPayStatus.isSuccess) {
                    widget.router.navigateToPaymentResult(
                      context: context,
                      isSuccess: true,
                    );
                  }
                  if (state.cardPayStatus.isError ||
                      state.platformPayStatus.isError) {
                    widget.router.navigateToPaymentResult(
                      context: context,
                      isSuccess: false,
                    );
                  }
                },
                builder: (context, state) {
                  final bloc = context.read<CreateSubscriptionBloc>();
                  return Padding(
                    padding: EdgeInsets.only(
                      top: 20.h,
                      bottom: context.viewInsets.bottom + 40.h,
                      left: 18.w,
                      right: 18.w,
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        spacing: 15.h,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          icon.happyMainIcon.svg(
                            width: 98.w,
                            height: 91.h,
                          ),
                          Text(
                            locale.enterCardDetails,
                            style: textStyle.body.mBody22,
                          ),
                          CardField(
                            cursorColor: color.inputField.bgActive,
                            decoration: InputDecoration(
                              iconColor: color.button.bgSecondary,
                              enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: color.switcherColors.white,
                                ),
                              ),
                              focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: color.switcherColors.white,
                                ),
                              ),
                              disabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: color.switcherColors.white,
                                ),
                              ),
                              hintStyle: textStyle.body.mBody14.copyWith(
                                color: color.textColors.textWhite,
                              ),
                            ),
                            style: textStyle.body.mBody14
                                .copyWith(color: color.textColors.textWhite),
                            onCardChanged: (d) => d?.complete,
                          ),
                          CustomButton(
                            onPressed: () async {
                              bloc.add(
                                SetCreatePmEvent(),
                              );
                            },
                            borderRadius: 15.r,
                            buttonColor: color.button.bgPrimary,
                            height: 48.h,
                            width: double.infinity,
                            isLoading: state.cardPayStatus.isLoading,
                            child: Text(
                              locale.subscribe,
                              style: textStyle.body.mBody20.copyWith(
                                color: color.textColors.textWarmBlack,
                              ),
                            ),
                          ),
                          // if (Platform.isAndroid)
                          //   pay.GooglePayButton(
                          //     paymentConfiguration:
                          //         pay.PaymentConfiguration.fromJsonString(
                          //       jsonEncode(gPayJson),
                          //     ),
                          //     paymentItems: [
                          //       pay.PaymentItem(
                          //         amount: '5.00',
                          //         label: "Monthly pay",
                          //       ),
                          //     ],
                          //     onPaymentResult: (paymentResult) async {
                          //       bloc.add(
                          //         SetPlatformPmEvent(
                          //           paymentResult: paymentResult,
                          //         ),
                          //       );
                          //     },
                          //   ),
                          // if (Platform.isIOS)
                          //   pay.ApplePayButton(
                          //     width: double.infinity,
                          //     height: 48.h,
                          //     style: pay.ApplePayButtonStyle.black,
                          //     type: pay.ApplePayButtonType.subscribe,
                          //     cornerRadius: 15.r,
                          //     paymentConfiguration:
                          //         pay.PaymentConfiguration.fromJsonString(
                          //       jsonEncode(apple_pay),
                          //     ),
                          //     paymentItems: [
                          //       pay.PaymentItem(
                          //         amount: '5.00',
                          //         label: "Monthly pay",
                          //       ),
                          //     ],
                          //     onPaymentResult: (paymentResult) async {
                          //       bloc.add(
                          //         SetPlatformPmEvent(
                          //           paymentResult: paymentResult,
                          //         ),
                          //       );
                          //     },
                          //   ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          }),
    );
  }
}
