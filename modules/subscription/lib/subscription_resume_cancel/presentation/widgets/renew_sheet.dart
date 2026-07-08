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
                  BlocConsumer<ResumeSubscriptionBloc, ResumeSubscriptionState>(
                listenWhen: (previous, current) =>
                    previous.status != current.status,
                listener: (context, state) {
                  if (state.status.isError && state.error != null) {
                    context.showFailureSnackBar(state.error!);
                  }
                  // Renewed — close the sheet so the user gets feedback instead
                  // of a button that silently stops loading.
                  if (state.status.isSuccess) {
                    Navigator.of(context).maybePop();
                  }
                },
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
                        locale.renewYourSubscription,
                        style: textStyle.body.sbBody20,
                      ),
                      Text(
                        locale.keepEnjoying,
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
