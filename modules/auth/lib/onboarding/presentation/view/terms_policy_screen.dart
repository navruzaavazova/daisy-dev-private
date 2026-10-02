import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class TermsPolicyScreen extends StatefulWidget {
  const TermsPolicyScreen({
    super.key,
    required this.router,
  });

  final TermsPolicyScreenRouter router;

  @override
  State<TermsPolicyScreen> createState() => _TermsPolicyScreenState();
}

class _TermsPolicyScreenState extends State<TermsPolicyScreen> {
  final TextEditingController _emailController = TextEditingController();
  ValidationState _emailValidationState = ValidationState.normal;

  static final _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  bool _isValidEmail(String email) => _emailRegex.hasMatch(email.trim());

  void _onEmailChanged(String _) {
    if (_emailValidationState != ValidationState.normal) {
      setState(() => _emailValidationState = ValidationState.normal);
    }
  }

  @override
  void initState() {
    super.initState();
    _loadDocument();
  }

  void _loadDocument({bool isRefresh = false}) {
    context.read<DocumentsBloc>().add(LoadDocumentEvent(
          slug: terms0fService,
          language: 'en',
          isRefresh: isRefresh,
        ));
  }

  /// Кружок свайпа крутится, пока запрос не завершится.
  Future<void> _onRefresh() async {
    final bloc = context.read<DocumentsBloc>();
    _loadDocument(isRefresh: true);
    await bloc.stream.firstWhere(
      (state) => !state.isRefreshing,
      orElse: () => bloc.state,
    );
  }

  void _onProceed() {
    final email = _emailController.text.trim();
    if (email.isEmpty || !_isValidEmail(email)) {
      setState(() => _emailValidationState = ValidationState.invalid);
      return;
    }
    context.read<SignUpFormBloc>().add(
          EmailSignUpFormEvent(
            email: email,
          ),
        );
    context.read<DocumentsBloc>().add(
          SubmitDocumentEvent(email: email),
        );
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final colors = context.themes.colors;
    final locale = context.appLocale;
    final icons = Assets.icons;
    final keyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;

    return Scaffold(
      backgroundColor: colors.bgColors.bgWhite,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  top: 9.h,
                  left: 26.w,
                  right: 26.w,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      locale.termsOfUsageAndPrivacyPolicy,
                      style: textStyle.heading.cDRHead24,
                      textAlign: TextAlign.center,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 10.h,
                      ),
                      child: SingleLine(
                        width: double.infinity,
                        height: 1,
                        color: colors.progressColors.lineGrey400,
                      ),
                    ),
                    Expanded(
                      child: BlocBuilder<DocumentsBloc, DocumentsState>(
                        buildWhen: (previous, current) =>
                            previous.loadDocumentStatus != current.loadDocumentStatus ||
                            previous.document != current.document ||
                            previous.error != current.error,
                        builder: (context, state) {
                          if (state.loadDocumentStatus.isLoading) {
                            return const Center(
                              child: CircularProgressIndicator.adaptive(),
                            );
                          }
                          if (state.loadDocumentStatus.isError) {
                            final failure = state.error;
                            // Свайп сверху вниз перезапрашивает документ —
                            // основной сценарий при потере соединения.
                            return RefreshIndicator(
                              onRefresh: _onRefresh,
                              child: CustomScrollView(
                                physics: const AlwaysScrollableScrollPhysics(),
                                slivers: [
                                  SliverFillRemaining(
                                    hasScrollBody: false,
                                    child: Center(
                                      child: failure != null
                                          ? FailureView(
                                              failure: failure,
                                              onRetry: _loadDocument,
                                            )
                                          : Text(
                                              state.errorMessage ?? '',
                                              style: textStyle.body.sfRBody14.copyWith(
                                                color: colors.textColors.textGrey800,
                                              ),
                                            ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }
                          if (state.loadDocumentStatus.isSuccess && state.document != null) {
                            return SingleChildScrollView(
                              child: Text(
                                state.document!.content,
                                style: textStyle.body.sfRBody14.copyWith(
                                  color: colors.textColors.textGrey800,
                                ),
                              ),
                            );
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: colors.bgColors.bgWhite,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(35.r),
                  topRight: Radius.circular(35.r),
                ),
                boxShadow: [
                  BoxShadow(
                    color: colors.bgColors.bgBlack.withValues(alpha: 0.25),
                    blurRadius: 40,
                    offset: const Offset(0, -10),
                  ),
                ],
              ),
              padding: EdgeInsets.only(
                top: 20.h,
                left: 22.w,
                right: 22.w,
                bottom: 32.h,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: Container(
                          width: 45.w,
                          height: 45.h,
                          decoration: BoxDecoration(
                            color: colors.daisyWareframeColors.lightGrey.withValues(alpha: 0.4),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: icons.arrowLeft.svg(
                              width: 16.w,
                              height: 16.h,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              locale.agreeDaisyServices,
                              style: textStyle.body.cDSBBody18.copyWith(
                                color: colors.textColors.textStaticBlack,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              locale.receiveWelcomeMessage,
                              style: textStyle.body.sfRBody16.copyWith(
                                color: colors.textColors.textGrey700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    locale.email,
                    style: textStyle.body.oRBody14.copyWith(
                      color: colors.textColors.textStaticBlack,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  CustomInputField(
                    controller: _emailController,
                    prefixIcon: icons.icNewMail.svg(
                      width: 18.w,
                      height: 18.h,
                      colorFilter: ColorFilter.mode(
                        _emailValidationState == ValidationState.invalid
                            ? colors.inputField.inputError
                            : colors.textColors.textGrey700,
                        BlendMode.srcIn,
                      ),
                    ),
                    hintText: locale.emailDomain,
                    hintTextStyle: textStyle.body.oRBody14.copyWith(
                      color: colors.inputField.hintTextColor,
                    ),
                    textStyle: textStyle.body.oRBody14.copyWith(
                      color: colors.inputField.activeColor,
                    ),
                    bgColor: colors.inputField.bgActive,
                    defaultBorderColor: colors.inputField.greenBorder,
                    cursorColor: colors.inputField.cursorColor,
                    validationState: _emailValidationState,
                    errorText: 'Please enter a valid email address',
                    height: 52.h,
                    onChanged: _onEmailChanged,
                  ),
                  if (!keyboardOpen) ...[
                    SizedBox(height: 20.h),
                    BlocConsumer<DocumentsBloc, DocumentsState>(
                      listenWhen: (previous, current) =>
                          previous.submitDocumentStatus != current.submitDocumentStatus,
                      listener: (context, state) {
                        if (state.submitDocumentStatus.isSuccess) {
                          context.read<SignUpFormBloc>().add(
                                EmailSignUpFormEvent(
                                  email: _emailController.text.trim(),
                                ),
                              );
                          widget.router.navigateToSignUp(context);
                        }
                      },
                      buildWhen: (previous, current) =>
                          previous.submitDocumentStatus != current.submitDocumentStatus,
                      builder: (context, state) {
                        return SwipeToConfirmButton(
                          onConfirmed: _onProceed,
                          label: locale.agreeProceed,
                          isLoading: state.submitDocumentStatus.isLoading,
                        );
                      },
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
