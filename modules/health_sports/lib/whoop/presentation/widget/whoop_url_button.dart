import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';
import 'package:url_launcher/url_launcher.dart';

class WhoopUrlButton extends StatelessWidget {
  const WhoopUrlButton(
      {super.key, required this.back, this.module = const WhoopDiModule()});
  final WhoopDiModule module;
  final VoidCallback back;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<WhoopUrlBloc>(
          create: (_) => module.get<WhoopUrlBloc>(),
          builder: (_, bloc) {
            return BlocProvider<WhoopUrlBloc>(
              create: (context) => bloc,
              child: BlocConsumer<WhoopUrlBloc, WhoopUrlState>(
                listenWhen: (prev, curr) =>
                    prev.error != curr.error || prev.status != curr.status,
                listener: (context, state) async {
                  if (state.status.isSuccess) {
                    final url = state.url;
                    if (url != null) {
                      final uri = Uri.parse(url.url);
                      if (await canLaunchUrl(uri)) {
                        await launchUrl(uri,
                            mode: LaunchMode.externalApplication);
                      }
                    } else {
                      context.showErrorSnackBar("An unknown error occurred with the link");
                    }
                  } else if (state.status.isError) {
                    context.showErrorSnackBar("An unknown error occurred with server");
                  }
                },
                builder: (context, state) {
                  return CustomButton(
                    onPressed: () => context.read<WhoopUrlBloc>().add(
                          SetWhoopUrlEvent(),
                        ),
                    isLoading: state.status.isLoading,
                    borderRadius: 15.r,
                    buttonColor: color.button.bgPrimary,
                    height: 40.h,
                    width: double.infinity,
                    child: Text(
                      "Connect to Whoop",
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
