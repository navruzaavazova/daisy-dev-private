import 'package:account/account.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:main/home/presentation/router/home_router.dart';
import 'package:main/home_summary/domain/formatting.dart';
import 'package:main/home_summary/presentation/bloc/home_summary_bloc.dart';
import 'package:main/home_summary/presentation/bloc/home_summary_event.dart';
import 'package:main/home_summary/presentation/widgets/home_summary_widget.dart';

/// Dedicated page for the AI day-summary. Hosts the same [HomeSummaryWidget]
/// that used to live inline on the home screen; the home header now shows only
/// the greeting, which taps through to here.
///
/// The blocs it reads ([HomeSummaryBloc], [GetProfileInfoBloc]) are provided
/// app-wide in `lib/app.dart`, so this routed page can consume them directly.
class AiSummaryScreen extends StatelessWidget {
  const AiSummaryScreen({super.key, required this.router});

  final HomeRouter router;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final now = DateTime.now();

    final profile = context.watch<GetProfileInfoBloc>().state.profile;
    final profilePhoto = profile?.profilePicture ?? '';
    final profileName = profile?.firstName ?? '';

    return Scaffold(
      backgroundColor: color.bgColors.bgWeak50,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MainTopBar(
              onBackPressed: () => router.back(context),
              title: greetingFor(now),
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async => context.read<HomeSummaryBloc>().add(
                      LoadHomeSummary(firstName: profileName, force: true),
                    ),
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
                  child: HomeSummaryWidget(
                    router: router,
                    profileName: profileName,
                    profilePhoto: profilePhoto,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
