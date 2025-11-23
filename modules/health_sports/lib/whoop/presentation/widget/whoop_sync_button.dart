import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class WhoopSyncButton extends StatelessWidget {
  const WhoopSyncButton(
      {super.key,
      required this.back,
      this.module = const WhoopDiModule(),
      required this.isSynced});
  final WhoopDiModule module;
  final VoidCallback back;
  final bool isSynced;
  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<WhoopSyncBloc>(
          create: (_) => module.get<WhoopSyncBloc>(),
          builder: (_, bloc) {
            return BlocProvider<WhoopSyncBloc>(
              create: (context) => bloc,
              child: BlocConsumer<WhoopSyncBloc, WhoopSyncState>(
                listenWhen: (prev, curr) =>
                    prev.error != curr.error || prev.status != curr.status,
                listener: (context, state) {
                  if (state.status.isSuccess) {
                  } else if (state.status.isError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("An unknown error occurred with server"),
                        backgroundColor: color.button.bgPrimary,
                        duration: const Duration(seconds: 3),
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  final bloc = context.read<WhoopSyncBloc>();
                  final detail = state.whoopDetail?.detail;

                  String buttonText;

                  if (state.status.isSuccess &&
                      detail != null &&
                      detail.isNotEmpty) {
                    buttonText = detail;
                  } else if (isSynced) {
                    buttonText = "Synced with Whoop";
                  } else {
                    buttonText = "Connect to Whoop";
                  }
                  return CustomButton(
                    onPressed: () {
                      if (isSynced) {
                        bloc.add(
                          UnsyncWhoopSyncEvent(),
                        );
                      } else {
                        bloc.add(
                          SyncWhoopSyncEvent(),
                        );
                      }
                    },
                    isLoading: state.status.isLoading,
                    borderRadius: 15.r,
                    buttonColor: color.button.bgPrimary,
                    height: 40.h,
                    width: double.infinity,
                    child: Text(
                      buttonText,
                      style: textStyle.body.mBody14.copyWith(
                        color: color.textColors.textWarmBlack,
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
