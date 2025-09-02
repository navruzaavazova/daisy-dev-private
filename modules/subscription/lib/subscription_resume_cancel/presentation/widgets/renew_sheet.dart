import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:subscription/subscription.dart';

class RenewSheet extends StatelessWidget {
  const RenewSheet(
      {super.key, this.module = const SubscriptionResumeCancelDiModule()});

  final SubscriptionResumeCancelDiModule module;

  @override
  Widget build(BuildContext context) {
    final asset = Assets.icons;
    final locale = context.appLocale;
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<ResumeSubscriptionBloc>(
        create: (context) => module.get<ResumeSubscriptionBloc>(),
        builder: (_, bloc) {
          return BlocProvider<ResumeSubscriptionBloc>(
            create: (_) => bloc,
            child: Padding(
              padding: EdgeInsets.only(
                top: 20.h,
                bottom: 40.h,
                left: 18.w,
                right: 18.w,
              ),
              child:
                  BlocBuilder<ResumeSubscriptionBloc, ResumeSubscriptionState>(
                builder: (context, state) {

                  return Column(
                    spacing: 15.h,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      asset.mainIcon.svg(
                        width: 98.w,
                        height: 91.h,
                      ),
                      Text(
                        state.status.isSuccess? state.resumeSubscriptionModel!.detail: locale.renewYourSubscription,
                        style: textStyle.body.sbBody20,
                      ),
                      Text(
                        state.status.isSuccess? state.resumeSubscriptionModel!.status: locale.keepEnjoying,
                        style: textStyle.body.rBody14,
                      ),
                      CustomButton(
                        onPressed: () =>
                            context.read<ResumeSubscriptionBloc>().add(
                                  SetResumeSubscriptionEvent(),
                                ),
                        borderRadius: 15.r,
                        buttonColor: color.button.bgPrimary,
                        height: 48.h,
                        width: double.infinity,
                        isLoading: state.status.isLoading,
                        child: Text(
                          locale.renew,
                          style: textStyle.body.mBody20.copyWith(
                            color: color.textColors.textWarmBlack,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
