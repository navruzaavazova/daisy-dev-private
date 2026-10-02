import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class GarminUrlButton extends StatelessWidget {
  const GarminUrlButton(
      {super.key, required this.back, this.module = const GarminDiModule()});
  final GarminDiModule module;
  final VoidCallback back;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<GarminAuthUrlBloc>(
          create: (_) => module.get<GarminAuthUrlBloc>(),
          builder: (_, bloc) {
            return BlocProvider<GarminAuthUrlBloc>(
              create: (context) => bloc,
              child: BlocConsumer<GarminAuthUrlBloc, GarminAuthUrlState>(
                listenWhen: (prev, curr) =>
                    prev.error != curr.error || prev.status != curr.status,
                listener: (context, state) {
                  if (state.status.isSuccess) {
                    final url = state.url;
                    if (url != null) {
                      Uri.parse(
                        url.url,
                      );
                    } else {
                      context.showErrorSnackBar("An unknown error occurred with the link");
                    }
                  } else if (state.status.isError) {
                    context.showErrorSnackBar("An unknown error occurred with server");
                  }
                },
                builder: (context, state) {
                  return CustomButton(
                    onPressed: () => context.read<GarminAuthUrlBloc>().add(
                          SetGarminAuthUrlEvent(),
                        ),
                    isLoading: state.status.isLoading,
                    borderRadius: 15.r,
                    buttonColor: color.button.bgPrimary,
                    height: 40.h,
                    width: double.infinity,
                    child: Text(
                      "Connect to Garmin",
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
