import 'package:account/account.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class LogOut extends StatelessWidget {
  const LogOut({
    super.key,
    required this.navigateToStart,
    required this.back,
    this.module = const AccountOptionsDiModule(),
  });
  final VoidCallback navigateToStart;
  final VoidCallback back;
  final AccountOptionsDiModule module;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final locale = context.appLocale;
    final textStyle = context.themes.textStyles;
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<LogOutBloc>(
        create: (_) => module.get<LogOutBloc>(),
        builder: (_, bloc) {
          return BlocProvider<LogOutBloc>(
            create: (_) => bloc,
            child: BlocConsumer<LogOutBloc, LogOutState>(
              listener: (context, state) {
                if (state.status.isSuccess) {
                  navigateToStart();
                } else if (state.status.isError) {
                  showDialog(
                    context: context,
                    builder: (context) => ErrorDialog(
                      bgColor: color.dialogColors.bgColor,
                      title: 'Error',
                      titleStyle: textStyle.body.cDMBody16,
                      subtitle: 'Something went wrong',
                      subStyle: textStyle.body.rBody14,
                      buttonText: locale.yes,
                      buttonBgColor: color.dialogColors.buttonBgColor,
                      buttonFunc: back,
                    ),
                  );
                }
              },
              builder: (context, state) {
                return CustomDialog(
                  bgColor: color.dialogColors.bgColor,
                  title: locale.log_out_title,
                  titleStyle: textStyle.body.cDSBBody18
                      .copyWith(color: color.textColors.textBrand700),
                  subtitle: locale.log_out_subtitle,
                  subStyle: textStyle.body.cDMBody16
                      .copyWith(color: color.textColors.textBrand700),
                  rightText: locale.yes,
                  leftText: locale.no,
                  buttonBgColor: color.textColors.textBrand700,
                  leftButton: back,
                  rightButton: () => context.read<LogOutBloc>().add(
                        SetLogOutEvent(),
                      ),
                  borderColor: color.colorTransparent.transparent,
                );
              },
            ),
          );
        },
      ),
    );
  }
}
