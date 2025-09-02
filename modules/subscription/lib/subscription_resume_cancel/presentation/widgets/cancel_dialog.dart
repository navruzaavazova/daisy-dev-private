import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:subscription/subscription.dart';

class CancelDialog extends StatelessWidget {
  const CancelDialog({
    super.key,
    required this.back,
    this.module = const SubscriptionResumeCancelDiModule(),
  });
  final VoidCallback back;

  final SubscriptionResumeCancelDiModule module;

  @override
  Widget build(BuildContext context) {
    final locale = context.appLocale;
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<CancelSubscriptionBloc>(
        create: (context) => module.get<CancelSubscriptionBloc>(),
        builder: (_, bloc) {
          return BlocProvider<CancelSubscriptionBloc>(
            create: (_) => bloc,
            child: Dialog(
              backgroundColor: color.containerColors.bgColor,
              child: SizedBox(
                height: 197.h,
                width: double.maxFinite,
                child: Padding(
                  padding: EdgeInsets.all(20.h),
                  child: BlocBuilder<CancelSubscriptionBloc,
                      CancelSubscriptionState>(
                    builder: (context, state) {
                      if (state.status.isLoading) {
                        return Center(
                          child: CircularProgressIndicator(
                            color: color.button.bgSecondary,
                          ),
                        );
                      } else if (state.status.isSuccess) {
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('Success'),
                          ],
                        );
                      } else if (state.status.isError) {
                        Column(
                          children: [
                            Text('Error'),
                          ],
                        );
                      }
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        spacing: 10.h,
                        children: [
                          Text(
                            textAlign: TextAlign.center,
                            locale.areYouSureCancel,
                            style: textStyle.body.sbBody14,
                          ),
                          Text(
                            textAlign: TextAlign.center,
                            locale.noRefunds,
                            style: textStyle.body.rBody14,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              TextButton(
                                onPressed: back,
                                child: Text(
                                  locale.no,
                                  style: textStyle.body.sbBody14,
                                ),
                              ),
                              ElevatedButton(
                                onPressed: () =>
                                    context.read<CancelSubscriptionBloc>().add(
                                          SetCancelSubscriptionEvent(
                                            deferredCancellation: true,
                                          ),
                                        ),
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                      8.r,
                                    ),
                                  ),
                                  backgroundColor: color.button.bgPrimary,
                                ),
                                child: Text(
                                  locale.yes,
                                  style: textStyle.body.sbBody14.copyWith(
                                    color: color.textColors.textWhite,
                                  ),
                                ),
                              )
                            ],
                          )
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
