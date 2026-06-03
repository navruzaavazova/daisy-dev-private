import 'dart:io';

import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:health_sports/health_sports.dart';

class HealthProviderScreen extends StatefulWidget {
  const HealthProviderScreen({super.key, required this.router});
  final HealthProviderRouter router;

  @override
  State<HealthProviderScreen> createState() => _HealthProviderScreenState();
}

class _HealthProviderScreenState extends State<HealthProviderScreen> {
  @override
  void initState() {
    super.initState();
    context
        .read<GetHealthProvidersBloc>()
        .add(const SetGetHealthProvidersEvent());
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final asset = Assets.icons;
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        elevation: 0,
        automaticallyImplyLeading: false,
        backgroundColor: color.bgColors.bgWarmBlack,
        title: GestureDetector(
          onTap: () => widget.router.back(context),
          child: asset.backMain.svg(
            width: 17.w,
            height: 14.h,
          ),
        ),
      ),
      backgroundColor: color.bgColors.bgWarmBlack,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 20.h,
          ),
          child: Column(
            spacing: 12.h,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (Platform.isIOS) ...[
                Text("Apple Health", style: textStyle.body.mBody32),
                AppleHealthButton(),
              ],
              if (Platform.isAndroid) ...[
                Text("Google Fit", style: textStyle.body.mBody32),
                GoogleFitButton(),
              ],
              BlocBuilder<GetHealthProvidersBloc, GetHealthProvidersState>(
                builder: (context, state) {
                  if (state.status.isLoading) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: color.button.bgSecondary,
                      ),
                    );
                  } else if (state.status.isSuccess) {
                    final providers = state.providers ?? [];

                    HealthProviderModel? findProvider(String name) {
                      try {
                        return providers.firstWhere((e) => e.provider == name);
                      } catch (_) {
                        return null;
                      }
                    }

                    final garmin = findProvider("garmin");
                    final whoop = findProvider("whoop");

                    return Column(
                      spacing: 12.h,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Garmin", style: textStyle.body.mBody32),
                        garmin == null
                            ? GarminUrlButton(
                                back: () {
                                  widget.router.back(context);
                                },
                              )
                            : GarminSyncButton(
                                back: () => widget.router.back(context),
                                isSynced: garmin.isSynced,
                              ),
                        SizedBox(height: 10.h),
                        Text("Whoop", style: textStyle.body.mBody32),
                        whoop == null
                            ? WhoopUrlButton(
                                back: () {
                                  widget.router.back(context);
                                },
                              )
                            : WhoopSyncButton(
                                back: () => widget.router.back(context),
                                isSynced: whoop.isSynced,
                              ),
                       
                      ],
                    );
                  }

                  return Center(
                    child: Text(
                      "Something went wrong",
                      style: textStyle.body.mBody32,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
