import 'package:common_base/common_base.dart';
import 'package:finance/finance.dart';
import 'package:flutter/material.dart';

class MoneyScreen extends StatefulWidget {
  const MoneyScreen({
    super.key,
    required this.router,
    this.isNewUser = false,
  });
  final MoneyRouter router;

  /// When true the category opens on the first-run [WelcomeFinanceScreen]
  /// instead of the dashboard. Driven by the home tile: the "Start" button
  /// (shown while the category has no data) passes true; tapping the tile body
  /// passes false. "Get Started" hands off to the dashboard in-place.
  final bool isNewUser;

  @override
  State<MoneyScreen> createState() => _MoneyScreenState();
}

class _MoneyScreenState extends State<MoneyScreen> {
  late bool _showWelcome = widget.isNewUser;

  // Opens the goal-creation flow, then refreshes the list when it returns so a
  // newly created goal shows up without a manual reload.
  Future<void> _createGoal() async {
    await widget.router.navigateToCreateGoal(context);
    if (mounted) context.read<FinanceGoalsCubit>().load();
  }

  @override
  Widget build(BuildContext context) {
    final router = widget.router;
    final color = context.themes.colors;
    final locale = context.appLocale;

    if (_showWelcome) {
      return WelcomeFinanceScreen(
        back: () => router.navigateToBack(context),
        onGetStarted: () => setState(() => _showWelcome = false),
      );
    }

    return Scaffold(
      backgroundColor: color.bgColors.bgWhite,
      // Subtle green→white glow behind the ring, matching the design. Uses the
      // shared calendar gradient token (pale mint → white); topCenter→center so
      // the tint is concentrated up top and the goals list sits on white.
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.center,
            colors: color.containerColors.bgGradient,
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              MainTopBar(
              onBackPressed: () => router.navigateToBack(context),
              title: locale.finance,
            ),
            Expanded(
              child: BlocBuilder<FinanceGoalsCubit, FinanceGoalsState>(
                builder: (context, state) => RefreshIndicator(
                  onRefresh: () =>
                      context.read<FinanceGoalsCubit>().load(),
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 120.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          locale.financialRoutineStart,
                          style: context.themes.textStyles.body.sfRBody14
                              .copyWith(
                            color: color.textColors.textBlack
                                .withValues(alpha: 0.5),
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          locale.overallInYear(DateTime.now().year),
                          style: context.themes.textStyles.heading.cDRHead36
                              .copyWith(
                            fontSize: 30.sp,
                            color: color.textColors.textBlack,
                          ),
                        ),
                        SizedBox(height: 24.h),
                        Center(
                          child: SavingsRingGauge(
                            fraction: state.overallFraction,
                            label: locale.totalSavedMoney,
                            centerAmount:
                                '\$${state.totalSaved.toStringAsFixed(0)}',
                          ),
                        ),
                        SizedBox(height: 32.h),
                        Row(
                          children: [
                            Text(
                              locale.finGoals,
                              style: context
                                  .themes.textStyles.heading.cDSBHead36
                                  .copyWith(
                                fontSize: 24.sp,
                                color: color.textColors.textBlack,
                              ),
                            ),
                            const Spacer(),
                            _AddGoalButton(onTap: _createGoal),
                          ],
                        ),
                        SizedBox(height: 8.h),
                        Divider(color: color.button.bgGrey200, height: 24.h),
                        _GoalsSection(state: state),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }
}

class _GoalsSection extends StatelessWidget {
  const _GoalsSection({required this.state});

  final FinanceGoalsState state;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;

    if (state.isLoading) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 40.h),
        child: const Center(child: CircularProgressIndicator()),
      );
    }
    if (state.hasError) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 32.h),
        child: Center(
          child: Text(
            locale.goalsLoadError,
            textAlign: TextAlign.center,
            style: textStyle.body.sfRBody14.copyWith(
              color: color.textColors.textBlack.withValues(alpha: 0.6),
            ),
          ),
        ),
      );
    }
    if (state.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 32.h),
        child: Center(
          child: Text(
            locale.noGoalsYet,
            textAlign: TextAlign.center,
            style: textStyle.body.sfRBody14.copyWith(
              color: color.textColors.textBlack.withValues(alpha: 0.6),
            ),
          ),
        ),
      );
    }

    final cubit = context.read<FinanceGoalsCubit>();
    return Column(
      children: [
        for (final goal in state.goals) ...[
          GoalCard(
            goal: goal,
            onTap: () => showGoalDetailSheet(context, goal, cubit),
          ),
          SizedBox(height: 14.h),
        ],
      ],
    );
  }
}

class _AddGoalButton extends StatelessWidget {
  const _AddGoalButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    return Material(
      color: color.button.bgDark200,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Padding(
          padding: EdgeInsets.all(12.r),
          child: Icon(
            Icons.add,
            size: 22.r,
            color: color.textColors.textWhite,
          ),
        ),
      ),
    );
  }
}
