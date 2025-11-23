import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class AppleHealthButton extends StatefulWidget {
  const AppleHealthButton(
      {super.key, this.module = const AppleHealthDiModule()});
  final AppleHealthDiModule module;

  @override
  State<AppleHealthButton> createState() => _AppleHealthButtonState();
}

class _AppleHealthButtonState extends State<AppleHealthButton> {
  @override
  void initState() {
    super.initState();
    context.read<AppleHealthBloc>().add(const CheckPermission());
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    return DiScopeWidget(
      module: widget.module,
      child: BlocDisposer<AppleHealthBloc>(
          create: (context) => widget.module.get<AppleHealthBloc>(),
          builder: (_, bloc) {
            return BlocProvider<AppleHealthBloc>(
              create: (context) => bloc,
              child: BlocBuilder<AppleHealthBloc, AppleHealthState>(
                builder: (context, state) {
                  final bloc = context.read<AppleHealthBloc>();

                  if (state.status == Statuses.loading) {
                    return const CircularProgressIndicator();
                  }

                  if (state.permissionGranted == true) {
                    return CustomButton(
                      width: double.infinity,
                      height: 40.h,
                      borderRadius: 15.r,
                      buttonColor: color.button.bgPrimary.withValues(
                        alpha: 0.5,
                      ),
                      borderColor: color.button.bgPrimary.withValues(
                        alpha: 0.5,
                      ),
                      onPressed: () => bloc.add(const Import()),
                      child: Text(
                        'Import data from Apple Health',
                        style: textStyle.body.rBody12,
                      ),
                    );
                  }

                  if (state.permissionGranted == false) {
                    return CustomButton(
                      width: double.infinity,
                      height: 40.h,
                      borderRadius: 15.r,
                      buttonColor: color.button.bgPrimary.withValues(
                        alpha: 0.5,
                      ),
                      borderColor: color.button.bgPrimary.withValues(
                        alpha: 0.5,
                      ),
                      onPressed: () => bloc.add(const RequestPermission()),
                      child: Text(
                        'Give permission to Apple Health',
                        style: textStyle.body.rBody12,
                      ),
                    );
                  }

                  // Первый запуск: сперва загрузить статус
                  return CustomButton(
                    width: double.infinity,
                    height: 40.h,
                    borderRadius: 15.r,
                    buttonColor: color.button.bgPrimary.withValues(
                      alpha: 0.5,
                    ),
                    borderColor: color.button.bgPrimary.withValues(
                      alpha: 0.5,
                    ),
                    onPressed: () => bloc.add(const CheckPermission()),
                    child: Text(
                      "Check Apple Health status",
                      style: textStyle.body.rBody12,
                    ),
                  );
                },
              ),
            );
          }),
    );
  }
}
