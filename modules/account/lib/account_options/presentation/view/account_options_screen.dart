import 'package:account/account.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
// Узкий импорт revenue_cat (без subscription-локали, чтобы не конфликтовать
// с account-овым extension appLocale).
import 'package:subscription/revenue_cat/revenue_cat.dart';

class AccountOptionsScreen extends StatefulWidget {
  const AccountOptionsScreen({
    super.key,
    required this.router,
  });
  final AccountOptionsRouter router;

  @override
  State<AccountOptionsScreen> createState() => _AccountOptionsScreenState();
}

class _AccountOptionsScreenState extends State<AccountOptionsScreen> {
  static const _helpSupportFormUrl =
      'https://docs.google.com/spreadsheets/d/1lbVy5L-o5V1Jg4d8UOAGQ3pOi8W-Hia8AOzoFdLubwo/edit?usp=sharing';

  Future<void> _openHelpSupport() async {
    final opened = await AppUrlLauncher.open(_helpSupportFormUrl);
    if (!opened && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open the support form')),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    context.read<GetProfileInfoBloc>().add(SetGetProfileInfoEvent());
  }

  /// Тир и срок одной строкой: пользователю нужно видеть не только «Pro», но и
  /// до какого числа он действует, а сгоревший триал — отличать от «просто Free».
  String _planSubtitle(ProStatus plan) {
    final locale = context.appLocale;
    final expiresAt = plan.expiresAt;
    final date = expiresAt == null ? null : DateFormat('d MMM').format(expiresAt);

    // Проблема со списанием важнее срока: доступ ещё есть, но оборвётся, если
    // не поправить способ оплаты. Тап по строке ведёт в Customer Center.
    if (plan.billingIssue) return locale.planBillingIssue;

    return switch (plan.tier) {
      PlanTier.trial => date == null ? locale.planPro : locale.planTrialEnds(date),
      PlanTier.pro => switch ((plan.willRenew, date)) {
          (_, null) => locale.planPro,
          (true, final String d) => locale.planRenews(d),
          (false, final String d) => locale.planEnds(d),
        },
      PlanTier.free => plan.trialExpired ? locale.planTrialEnded : locale.planFree,
    };
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final locale = context.appLocale;
    final textStyle = context.themes.textStyles;
    final asset = Assets.icons;
    final image = Assets.images;
    return Scaffold(
      appBar: MainTopBar(
        title: locale.profile,
      ),
      backgroundColor: color.bgColors.bgSub,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            right: -5,
            left: 0,
            child: image.bgLeftEllipse.image(
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.only(
                left: 20.w,
                top: 24.h,
                right: 20.w,
                bottom: 10.h,
              ),
              child: BlocBuilder<GetProfileInfoBloc, GetProfileInfoState>(builder: (context, state) {
                return SingleChildScrollView(
                  child: Column(
                    spacing: 10.h,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () => widget.router.navigateToEditProfile(context),
                        child: CommonContainer(
                          bgColor: color.button.bgSub300.withValues(
                            alpha: 0.5,
                          ),
                          borderRadius: 20.r,
                          borderColor: color.button.bgSecondary,
                          height: 250.h,
                          width: double.infinity,
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20.w,
                              vertical: 24.h,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(
                                    bottom: 10.h,
                                  ),
                                  // Бейдж висит на краю аватара, поэтому
                                  // Clip.none — иначе широкий «Trial · 5d»
                                  // обрежется по границе стека.
                                  child: Stack(
                                    clipBehavior: Clip.none,
                                    children: [
                                      ProfileAvatar(
                                        imageUrl: state.profile?.profilePicture,
                                      ),
                                      Positioned(
                                        top: -4,
                                        right: -12,
                                        child: const ProBadge.detailed(),
                                      ),
                                    ],
                                  ),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Flexible(
                                      child: Text(
                                        "${state.profile?.firstName} ${state.profile?.lastName}",
                                        style: textStyle.body.cDSBBody24,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    SizedBox(width: 6.w),
                                    Icon(
                                      Icons.edit_outlined,
                                      size: 18.w,
                                      color: color.textColors.textGray600,
                                    ),
                                  ],
                                ),
                                SizedBox(height: 6.h),
                                Text(
                                  "${state.profile?.email}",
                                  style: textStyle.body.sfRBody16.copyWith(
                                    color: color.textColors.textGray600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 20.h,
                      ),

                      AccountButton(
                        onTap: () => widget.router.navigateToSettings(context),
                        title: locale.settings,
                        subtitle: locale.goToSettings,
                        icon: asset.iconSettings.svg(
                          width: 24.w,
                          height: 24.h,
                          color: color.bgColors.bgBlack,
                        ),
                      ),

                      // TODO: выяснить, нужна ли реализация календаря
                      // if (Platform.isAndroid)
                      //   AccountButton(
                      //     onTap: () => widget.router.navigateToCalendar(context),
                      //     title: 'Google Calendar',
                      //     subtitle: 'Google Calendar',
                      //     icon: ...,
                      //   ),
                      // TODO: healthProviders больше не нужен
                      // AccountButton(
                      //   onTap: () => widget.router.navigateToHealthProvider(context),
                      //   title: 'Health Providers',
                      //   subtitle: 'Health Providers',
                      //   icon: ...,
                      // ),
                      AccountButton(
                        onTap: _openHelpSupport,
                        title: locale.healthSupport,
                        subtitle: locale.healthSupport,
                        icon: asset.icHeadphone.svg(
                          width: 24.w,
                          height: 24.h,
                          color: color.bgColors.bgBlack,
                        ),
                      ),
                      AccountButton(
                        onTap: () => widget.router.navigateToReports(context),
                        title: locale.reports,
                        subtitle: locale.exportYourData,
                        icon: asset.export.svg(
                          width: 24.w,
                          height: 24.h,
                        ),
                      ),
                      BlocBuilder<RevenueCatBloc, RevenueCatState>(
                        builder: (context, state) => AccountButton(
                          onTap: () => widget.router.navigateToSubscriptionStatus(
                            context,
                          ),
                          title: locale.subscription,
                          // Статус из RevenueCat (источник правды): тир + срок.
                          subtitle: _planSubtitle(state.plan),
                          icon: asset.subscriptionProfile.svg(
                            width: 24.w,
                            height: 24.h,
                          ),
                        ),
                      ),
                      AccountButton(
                        onTap: () => showDialog(
                          context: context,
                          builder: (_) => LogOut(
                            navigateToStart: () => widget.router.navigateToStart(context),
                            back: () => widget.router.navigateToBack(
                              context,
                            ),
                          ),
                        ),
                        isDestructive: true,
                        title: locale.logOut,
                        subtitle: locale.logOut,
                        icon: asset.icLogOut.svg(
                          width: 24.w,
                          height: 24.h,
                          colorFilter: ColorFilter.mode(
                            color.textColors.textRed400,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
