import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class GoogleFitButton extends StatefulWidget {
  const GoogleFitButton({super.key, this.module = const GoogleFitDiModule()});
  final GoogleFitDiModule module;

  @override
  State<GoogleFitButton> createState() => _GoogleFitButtonState();
}

class _GoogleFitButtonState extends State<GoogleFitButton> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return DiScopeWidget(
      module: widget.module,
      child: BlocDisposer<GoogleFitBloc>(
          create: (context) => widget.module.get<GoogleFitBloc>(),
          builder: (_, bloc) {
            return BlocProvider<GoogleFitBloc>(
              create: (context) => bloc,
              child: BlocBuilder<GoogleFitBloc, GoogleFitState>(
                builder: (context, state) {
                  final bloc = context.read<GoogleFitBloc>();

                  if (state.status == Statuses.loading) {
                    return const CircularProgressIndicator();
                  }

                  if (state.permissionGranted == true) {
                    return CustomButton(
                      width: double.infinity,
                      height: 40.h,
                      borderRadius: 15.r,
                      buttonColor: color.button.bgPrimary,
                      borderColor: color.button.bgPrimary,
                      onPressed: () => bloc.add(const GoogleFitImport()),
                      child: Text(
                        'Import data from Google Fit',
                        style: textStyle.body.sbBody14.copyWith(
                          color: color.textColors.textWarmBlack,
                        ),
                      ),
                    );
                  }

                  if (state.permissionGranted == false) {
                    return CustomButton(
                      width: double.infinity,
                      height: 40.h,
                      borderRadius: 15.r,
                      buttonColor: color.button.bgPrimary,
                      borderColor: color.button.bgPrimary,
                      onPressed: () =>
                          bloc.add(const GoogleFitRequestPermission()),
                      child: Text(
                        'Give permission to Google Fit',
                        style: textStyle.body.sbBody14.copyWith(
                          color: color.textColors.textWarmBlack,
                        ),
                      ),
                    );
                  }

                  // Первый запуск: сперва загрузить статус
                  return CustomButton(
                    width: double.infinity,
                    height: 40.h,
                    borderRadius: 15.r,
                    buttonColor: color.button.bgPrimary,
                    borderColor: color.button.bgPrimary,
                    onPressed: () => bloc.add(const GoogleFitCheckPermission()),
                    child: Text(
                      "Check Google Fit status",
                      style: textStyle.body.sbBody14.copyWith(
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
