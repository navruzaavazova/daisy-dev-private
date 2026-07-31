import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({
    super.key,
    required this.router,
    required this.email,
    required this.otp,
  });
  final ResetPasswordRouter router;
  final String email;
  final String otp;

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  final FocusNode passwordFocusNode = FocusNode();
  final FocusNode confirmPasswordFocusNode = FocusNode();
  bool _canSubmit = false;

  @override
  void initState() {
    super.initState();
    passwordController.addListener(_onPasswordsChanged);
    confirmPasswordController.addListener(_onPasswordsChanged);
  }

  void _onPasswordsChanged() {
    final canSubmit = passwordController.text.trim().isNotEmpty &&
        confirmPasswordController.text.trim().isNotEmpty;
    if (canSubmit != _canSubmit) {
      setState(() => _canSubmit = canSubmit);
    }
  }

  @override
  void dispose() {
    passwordController.removeListener(_onPasswordsChanged);
    confirmPasswordController.removeListener(_onPasswordsChanged);
    passwordController.dispose();
    confirmPasswordController.dispose();
    passwordFocusNode.dispose();
    confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final locale = context.appLocale;
    final image = Assets.images;
    final icon = Assets.icons;
    final bloc = context.read<ResetPasswordBloc>();

    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    final hasKeyboard = keyboardHeight > 0;
    String? message;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      extendBodyBehindAppBar: true,
      backgroundColor: color.bgColors.bgWhite,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => widget.router.navigateToBack(context),
          icon: icon.chevronLeft.svg(
            width: 20.w,
            height: 20.h,
            colorFilter: ColorFilter.mode(
              color.textColors.textBrand900,
              BlendMode.srcIn,
            ),
          ),
        ),
        title: Text(
          locale.newPassword,
          style: textStyle.body.cDMBody24.copyWith(
            color: color.textColors.textBrand900,
          ),
        ),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: image.bgSignIn.image(fit: BoxFit.cover),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: BlocConsumer<ResetPasswordBloc, ResetPasswordState>(
                listener: (context, state) {
                  if (state.status.isSuccess) {
                    showDialog(
                        context: context,
                        builder: (context) {
                          return ResetPassResultAlert(
                            goSignIn: () => widget.router.navigateToSignIn(context),
                          );
                        });
                  } else if (state.status.isError) {
                    message = state.message;
                    if (state.error?.message == locale.serverError) {
                      showDialog(
                        context: context,
                        builder: (context) => ServerErrorDialog(
                          navigateToBack: () => widget.router.navigateToBack(context),
                        ),
                      );
                    }
                  }
                },
                builder: (context, state) {
                  final isLoading = state.status.isLoading;

                  return Column(
                    children: [
                      Expanded(
                        child: ListView(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(
                                top: hasKeyboard ? 10.h : 40.h,
                                bottom: 20.h,
                              ),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                                width: hasKeyboard ? 80.w : 170.w,
                                height: hasKeyboard ? 80.h : 170.h,
                                child: image.newAiPetal.image(
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                            Text(
                              locale.nowChangePassword,
                              textAlign: TextAlign.center,
                              style: textStyle.heading.cDMHead24.copyWith(
                                color: color.textColors.textBrand900,
                              ),
                            ),
                            CustomInputField(
                              label: locale.newPassword,
                              hintText: locale.enterPassword,
                              controller: passwordController,
                              focusNode: passwordFocusNode,
                              textInputAction: TextInputAction.next,
                              onSubmitted: (_) => confirmPasswordFocusNode.requestFocus(),
                              textStyle: textStyle.body.oRBody14,
                              borderRadius: 10.r,
                              hintTextStyle: textStyle.body.oRBody14.copyWith(
                                color: color.inputField.hintTextColor,
                              ),
                              height: 50.h,
                              bgColor: color.inputField.bgActive,
                              prefixIcon: Assets.icons.icKey.svg(
                                width: 20.w,
                                height: 20.h,
                              ),
                              obscureToggleEnabled: true,
                              defaultBorderColor: color.inputField.greenBorder,
                              cursorColor: color.inputField.cursorColor,
                              showShadow: true,
                              validationState: state.status.isError
                                  ? ValidationState.invalid
                                  : ValidationState.normal,
                              onChanged: (_) => bloc.add(ResetSendEvent()),
                            ),
                            SizedBox(height: 20.h),
                            CustomInputField(
                              label: locale.confirmPassword,
                              hintText: locale.enterPassword,
                              controller: confirmPasswordController,
                              focusNode: confirmPasswordFocusNode,
                              textInputAction: TextInputAction.done,
                              onSubmitted: (_) => FocusScope.of(context).unfocus(),
                              textStyle: textStyle.body.oRBody14,
                              borderRadius: 10.r,
                              hintTextStyle: textStyle.body.oRBody14.copyWith(
                                color: color.inputField.hintTextColor,
                              ),
                              height: 50.h,
                              bgColor: color.inputField.bgActive,
                              prefixIcon: Assets.icons.icConfirm.svg(
                                width: 20.w,
                                height: 20.h,
                              ),
                              obscureToggleEnabled: true,
                              defaultBorderColor: color.inputField.greenBorder,
                              cursorColor: color.inputField.cursorColor,
                              showShadow: true,
                              validationState: state.status.isError
                                  ? ValidationState.invalid
                                  : ValidationState.normal,
                              errorText: message,
                              onChanged: (_) => bloc.add(ResetSendEvent()),
                            ),
                          ],
                        ),
                      ),
                      CustomButton(
                        onPressed: _canSubmit && !isLoading
                            ? () => bloc.add(
                                  SetResetPasswordEvent(
                                    email: widget.email,
                                    otpCode: widget.otp,
                                    newPassword: passwordController.text,
                                    confirmPassword: confirmPasswordController.text,
                                  ),
                                )
                            : null,
                        isLoading: isLoading,
                        borderRadius: 40.r,
                        buttonColor: _canSubmit ? color.button.bgDark200 : color.button.bgGrey200,
                        height: 71.h,
                        width: double.infinity,
                        child: Text(
                          locale.tConfirm,
                          style: textStyle.body.pMBody20.copyWith(
                            color: _canSubmit
                                ? color.textColors.textWhite
                                : color.textColors.textSoft400,
                          ),
                        ),
                      ),
                      SizedBox(height: 16.h),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
