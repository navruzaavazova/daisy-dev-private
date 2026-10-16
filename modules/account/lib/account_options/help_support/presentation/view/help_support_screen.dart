import 'package:account/account.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class HelpSupportScreen extends StatefulWidget {
  const HelpSupportScreen({
    super.key,
    required this.router,
  });

  final HelpSupportRouter router;

  @override
  State<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends State<HelpSupportScreen> {
  /// id раскрытых вопросов FAQ — чисто UI-состояние, в блок не выносим.
  final Set<int> _expandedFaqIds = {};

  @override
  void initState() {
    super.initState();
    context.read<HelpSupportBloc>().add(const LoadHelpSupportEvent());
  }

  void _toggleFaq(int id) {
    setState(() {
      if (!_expandedFaqIds.remove(id)) _expandedFaqIds.add(id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final image = Assets.images;

    return Scaffold(
      appBar: MainTopBar(
        title: 'H&S',
        onBackPressed: () => widget.router.navigateToBack(context),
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
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _HelpSupportHeader(),
                    SizedBox(height: 24.h),
                    Text(
                      'Frequently asked questions',
                      style: textStyle.body.cDSBBody20,
                    ),
                    SizedBox(height: 12.h),
                    BlocBuilder<HelpSupportBloc, HelpSupportState>(
                      buildWhen: (previous, current) =>
                          previous.loadFaqStatus != current.loadFaqStatus || previous.faq != current.faq,
                      builder: (context, state) {
                        if (state.loadFaqStatus.isLoading) {
                          return Padding(
                            padding: EdgeInsets.symmetric(vertical: 40.h),
                            child: const Center(
                              child: CircularProgressIndicator.adaptive(),
                            ),
                          );
                        }
                        if (state.loadFaqStatus.isError) {
                          return Text(
                            state.errorMessage ?? 'Could not load the questions',
                            style: textStyle.body.sfRBody14.copyWith(
                              color: color.textColors.textGray600,
                            ),
                          );
                        }
                        return Column(
                          spacing: 10.h,
                          children: [
                            for (final item in state.faq)
                              FaqItemTile(
                                question: item.question,
                                answer: item.answer,
                                isExpanded: _expandedFaqIds.contains(item.id),
                                onTap: () => _toggleFaq(item.id),
                              ),
                          ],
                        );
                      },
                    ),
                    SizedBox(height: 28.h),
                    Text(
                      'Still need help?',
                      style: textStyle.body.cDSBBody20,
                    ),
                    SizedBox(height: 6.h),
                    Text(
                      'Describe your problem and we will get back to you by email.',
                      style: textStyle.body.sfRBody14.copyWith(
                        color: color.textColors.textGray600,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    BlocBuilder<HelpSupportBloc, HelpSupportState>(
                      buildWhen: (previous, current) =>
                          previous.sendRequestStatus != current.sendRequestStatus ||
                          previous.contactEmail != current.contactEmail,
                      builder: (context, state) {
                        final bloc = context.read<HelpSupportBloc>();

                        if (state.sendRequestStatus.isSuccess) {
                          return SupportRequestSent(
                            email: state.contactEmail,
                            onSendAnother: () => bloc.add(const ResetSupportRequestStatusEvent()),
                          );
                        }

                        return SupportForm(
                          initialEmail: state.contactEmail,
                          isSending: state.sendRequestStatus.isLoading,
                          errorMessage: state.sendRequestStatus.isError ? state.errorMessage : null,
                          onSubmit: ({
                            required SupportTopic topic,
                            required String email,
                            required String message,
                          }) =>
                              bloc.add(
                            SendSupportRequestEvent(
                              topic: topic,
                              email: email,
                              message: message,
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 24.h),
                    Center(
                      child: GestureDetector(
                        onTap: () => widget.router.navigateToPrivacyPolicy(context),
                        child: Text(
                          'Privacy Policy',
                          style: textStyle.body.sfRBody14.copyWith(
                            color: color.textColors.textGray600,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HelpSupportHeader extends StatelessWidget {
  const _HelpSupportHeader();

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final asset = Assets.icons;

    return CommonContainer(
      width: double.infinity,
      borderRadius: 20.r,
      borderColor: color.button.bgSecondary,
      bgColor: color.button.bgSub300.withValues(alpha: 0.5),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 20.w,
          vertical: 24.h,
        ),
        child: Column(
          children: [
            asset.icHeadphone.svg(
              width: 48.w,
              height: 48.h,
              color: color.bgColors.bgBlack,
            ),
            SizedBox(height: 16.h),
            Text(
              'Help and Support',
              style: textStyle.body.cDSBBody24,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 4.h),
            Text(
              'Find a quick answer or write to us directly',
              style: textStyle.body.sfRBody16.copyWith(
                color: color.textColors.textGray600,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
