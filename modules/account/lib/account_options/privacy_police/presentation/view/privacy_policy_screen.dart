import 'package:account/account.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatefulWidget {
  const PrivacyPolicyScreen({
    super.key,
    required this.router,
  });

  final PrivacyPolicyRouter router;

  @override
  State<PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {
  @override
  void initState() {
    super.initState();
    context.read<PrivacyPolicyBloc>().add(const LoadPrivacyPolicyEvent(
          slug: terms0fService,
          language: 'en',
        ));
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final image = Assets.images;

    return Scaffold(
      appBar: MainTopBar(
        title: 'Privacy Policy',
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
              child: BlocBuilder<PrivacyPolicyBloc, PrivacyPolicyState>(
                buildWhen: (previous, current) =>
                    previous.loadDocumentStatus != current.loadDocumentStatus ||
                    previous.document != current.document,
                builder: (context, state) {
                  if (state.loadDocumentStatus.isLoading) {
                    return const Center(
                      child: CircularProgressIndicator.adaptive(),
                    );
                  }
                  if (state.loadDocumentStatus.isError) {
                    return Center(
                      child: Text(
                        state.errorMessage ?? '',
                        style: textStyle.body.sfRBody14.copyWith(
                          color: color.textColors.textGray600,
                        ),
                      ),
                    );
                  }
                  if (state.loadDocumentStatus.isSuccess && state.document != null) {
                    final document = state.document!;
                    return SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            document.documentTitle,
                            style: textStyle.body.cDSBBody24,
                          ),
                          SizedBox(height: 12.h),
                          Text(
                            document.content,
                            style: textStyle.body.sfRBody14.copyWith(
                              color: color.textColors.textGray600,
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
