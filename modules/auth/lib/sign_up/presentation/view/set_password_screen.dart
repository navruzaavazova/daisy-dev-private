import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class SetPasswordScreen extends StatefulWidget {
  const SetPasswordScreen({
    super.key,
    required this.router,
  });

  final SetPasswordRouter router;

  @override
  State<SetPasswordScreen> createState() => _SetPasswordScreenState();
}

class _SetPasswordScreenState extends State<SetPasswordScreen> {
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _passwordFocusNode = FocusNode();
  final _confirmPasswordFocusNode = FocusNode();
  bool _canSubmit = false;

  @override
  void initState() {
    super.initState();
    _passwordController.addListener(_onPasswordsChanged);
    _confirmPasswordController.addListener(_onPasswordsChanged);
  }

  void _onPasswordsChanged() {
    final canSubmit = _passwordController.text.trim().isNotEmpty &&
        _confirmPasswordController.text.trim().isNotEmpty;

    if (canSubmit != _canSubmit) {
      setState(() => _canSubmit = canSubmit);
    }
  }

  @override
  void dispose() {
    _passwordController.removeListener(_onPasswordsChanged);
    _confirmPasswordController.removeListener(_onPasswordsChanged);
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final locale = context.appLocale;
    final image = Assets.images;

    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    final hasKeyboard = keyboardHeight > 0;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          Positioned.fill(
            child: image.bgSignIn.image(fit: BoxFit.cover),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: BlocConsumer<SignUpBloc, SignUpState>(
                listenWhen: (prev, curr) =>
                    prev.signUpStatus != curr.signUpStatus ||
                    prev.shouldNavigateToVerify != curr.shouldNavigateToVerify,
                listener: (context, state) {
                  if (state.signUpStatus == Statuses.success) {
                    final email = context.read<SignUpFormBloc>().state.email;

                    if (email != null) {
                      widget.router.navigateToVerify(
                        context: context,
                        email: email,
                      );
                    }
                  }
                  if (state.shouldNavigateToVerify) {
                    final email =
                        context.read<SignUpFormBloc>().state.email ?? '';
                    widget.router.navigateToVerify(
                      context: context,
                      email: email,
                    );
                  }
                  // Todo: показать ошибку, если state.signUpStatus == Statuses.error
                },
                builder: (context, state) {
                  final isLoading = state.signUpStatus == Statuses.loading;

                  return Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12.w),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            locale.setPassword,
                            style: textStyle.heading.cDSBHead36.copyWith(
                              color: color.textColors.textBrand700,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 14.h),
                      Divider(
                        height: 1.h,
                        color: color.progressColors.lineGrey400,
                        indent: 12.w,
                        endIndent: 12.w,
                      ),
                      Expanded(
                        child: ListView(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(
                                top: hasKeyboard ? 10.h : 40.h,
                              ),
                              child: Hero(
                                tag: aiPetal,
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                  width: hasKeyboard ? 50.w : 170.w,
                                  height: hasKeyboard ? 50.h : 170.h,
                                  child: image.newAiPetal.image(
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            ),
                            Hero(
                              tag: "letsCreateSuperSecretPassword",
                              child: Text(
                                locale.letsCreateSuperSecretPassword,
                                textAlign: TextAlign.center,
                                style: textStyle.heading.cDRHead36.copyWith(
                                  color: color.textColors.textBrand900,
                                  fontSize: hasKeyboard ? 24.sp : 36.sp,
                                ),
                              ),
                            ),
                            Hero(
                              tag: passwordTextField,
                              child: Text(
                                locale.password,
                                textAlign: TextAlign.center,
                                style: textStyle.heading.cDSBHead36.copyWith(
                                  color: color.textColors.textBrand900,
                                  fontSize: hasKeyboard ? 24.sp : 36.sp,
                                ),
                              ),
                            ),
                            SizedBox(height: 10.h),
                            CustomInputField(
                              label: locale.createStrongPassword,
                              hintText: locale.enterPassword,
                              controller: _passwordController,
                              focusNode: _passwordFocusNode,
                              textInputAction: TextInputAction.next,
                              onSubmitted: (_) =>
                                  _confirmPasswordFocusNode.requestFocus(),
                              textStyle: textStyle.body.oRBody14,
                              borderRadius: 10.r,
                              hintTextStyle: textStyle.body.oRBody14.copyWith(
                                  color: color.inputField.hintTextColor),
                              height: 50.h,
                              bgColor: color.inputField.bgActive,
                              prefixIcon: Assets.icons.icKey.svg(
                                width: 20.w,
                                height: 20.h,
                              ),
                              validationState: state.signUpStatus.isError
                                  ? ValidationState.invalid
                                  : ValidationState.normal,
                              onChanged: (_) => context.read<SignUpBloc>().add(
                                    SignUpResetEvent(),
                                  ),
                              obscureToggleEnabled: true,
                              defaultBorderColor: color.inputField.greenBorder,
                              cursorColor: color.inputField.cursorColor,
                              showShadow: true,
                            ),
                            // SizedBox(height: 20.h),
                            CustomInputField(
                              label: locale.confirmPassword,
                              hintText: locale.enterPassword,
                              controller: _confirmPasswordController,
                              focusNode: _confirmPasswordFocusNode,
                              textInputAction: TextInputAction.done,
                              onSubmitted: (_) =>
                                  FocusScope.of(context).unfocus(),
                              textStyle: textStyle.body.oRBody14,
                              borderRadius: 10.r,
                              hintTextStyle: textStyle.body.oRBody14.copyWith(
                                  color: color.inputField.hintTextColor),
                              height: 50.h,
                              bgColor: color.inputField.bgActive,
                              prefixIcon: Assets.icons.icConfirm.svg(
                                width: 20.w,
                                height: 20.h,
                              ),
                              obscureToggleEnabled: true,
                              defaultBorderColor: color.inputField.greenBorder,
                              cursorColor: color.inputField.cursorColor,
                              onChanged: (_) => context.read<SignUpBloc>().add(
                                    SignUpResetEvent(),
                                  ),
                              validationState: state.signUpStatus.isError
                                  ? ValidationState.invalid
                                  : ValidationState.normal,
                              errorText: state.signUpStatus.isError
                                  ? state.errorMessage
                                  : null,
                              showShadow: true,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      CustomButton(
                        onPressed: _canSubmit && !isLoading
                            ? () {
                                final form =
                                    context.read<SignUpFormBloc>().state;

                                context.read<SignUpFormBloc>().add(
                                      SetPasswordSignUpFormEvent(
                                        password:
                                            _passwordController.text.trim(),
                                      ),
                                    );

                                context.read<SignUpBloc>().add(
                                      SetSignUpEvent(
                                        firstName: form.name ?? '',
                                        lastName: 'user',
                                        age: form.age ?? 0,
                                        gender: form.gender ?? '',
                                        email: form.email ?? '',
                                        password:
                                            _passwordController.text.trim(),
                                        confirmPassword:
                                            _confirmPasswordController.text
                                                .trim(),
                                      ),
                                    );
                              }
                            : null,
                        isLoading: isLoading,
                        borderRadius: 40.r,
                        buttonColor: _canSubmit
                            ? color.button.bgDark200
                            : color.button.bgGrey200,
                        height: 71.h,
                        width: double.infinity,
                        child: Text(
                          locale.createPassword,
                          style: textStyle.body.pMBody20.copyWith(
                            color: _canSubmit
                                ? color.textColors.textWhite
                                : color.textColors.textSoft400,
                          ),
                        ),
                      ),
                      SizedBox(height: 16.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '${locale.alreadyHaveAccount} ',
                            style: textStyle.body.sfMBody14.copyWith(
                              color: color.textColors.textSoft400,
                            ),
                          ),
                          GestureDetector(
                            onTap: () =>
                                widget.router.navigateToSignIn(context),
                            child: Text(
                              locale.signIn,
                              style: textStyle.body.gSBBody14.copyWith(
                                color: color.textColors.textBrand900,
                              ),
                            ),
                          ),
                        ],
                      ),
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
