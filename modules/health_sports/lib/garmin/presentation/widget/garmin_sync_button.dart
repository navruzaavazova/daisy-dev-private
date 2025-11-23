import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class GarminSyncButton extends StatelessWidget {
  const GarminSyncButton(
      {super.key,
      required this.back,
      this.module = const GarminDiModule(),
      required this.isSynced});
  final GarminDiModule module;
  final VoidCallback back;
  final bool isSynced;
  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final asset = Assets.icons;

    return DiScopeWidget(
      module: module,
      child: BlocDisposer<GarminSyncBloc>(
          create: (_) => module.get<GarminSyncBloc>(),
          builder: (_, bloc) {
            return BlocProvider<GarminSyncBloc>(
              create: (context) => bloc,
              child: BlocConsumer<GarminSyncBloc, GarminSyncState>(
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
                  final bloc = context.read<GarminSyncBloc>();
                  final detail = state.url?.detail;

                  String buttonText;

                  if (state.status.isSuccess &&
                      detail != null &&
                      detail.isNotEmpty) {
                    buttonText = detail;
                  } else if (isSynced) {
                    buttonText = "Synced with Garmin";
                  } else {
                    buttonText = "Connect to Garmin";
                  }
                  return CustomButton(
                    onPressed: () {
                      if (isSynced) {
                        bloc.add(
                          UnsyncGarminSyncEvent(),
                        );
                      } else {
                        bloc.add(
                          SyncGarminSyncEvent(),
                        );
                      }
                    },
                    isLoading: state.status.isLoading,
                    borderRadius: 15.r,
                    buttonColor: color.button.bgPrimary,
                    height: 40.h,
                    width: double.infinity,
                    child: Row(
                      children: [
                        Text(
                          buttonText,
                          style: textStyle.body.mBody14.copyWith(
                            color: color.textColors.textWarmBlack,
                          ),
                        ),
                        asset.garmin.svg(
                          height: 30,
                          width: 30,
                        )
                      ],
                    ),
                  );
                },
              ),
            );
          }),
    );
  }
}
