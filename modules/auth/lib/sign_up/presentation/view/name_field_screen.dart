import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class NameFieldScreen extends StatefulWidget {
  const NameFieldScreen({
    super.key,
    required this.router,
    this.onPetalSizeChanged,
  });

  final NameFieldRouter router;
  final ValueChanged<double>? onPetalSizeChanged;

  @override
  State<NameFieldScreen> createState() => _NameFieldScreenState();
}

class _NameFieldScreenState extends State<NameFieldScreen> {
  final _nameController = TextEditingController();
  bool _isNameValid = false;

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_onNameChanged);
  }

  // Имя считается валидным от 2 символов (после trim).
  void _onNameChanged() {
    final isValid = _nameController.text.trim().length >= 3;
    if (isValid != _isNameValid) setState(() => _isNameValid = isValid);
  }

  @override
  void dispose() {
    _nameController.removeListener(_onNameChanged);
    _nameController.dispose();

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
              child: Column(
                children: [
                  Expanded(
                    child: ListView(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              locale.signUp,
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
                        Padding(
                          padding: EdgeInsets.only(
                            top: 10.h,
                          ),
                          child: Hero(
                            tag: 'aiPetal',
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                              width: hasKeyboard ? 110 : 200,
                              height: hasKeyboard ? 110 : 200,
                              child:
                                  image.newAiPetal.image(fit: BoxFit.contain),
                            ),
                          ),
                        ),
                        Text(
                          locale.whatYourName,
                          textAlign: TextAlign.center,
                          style: textStyle.heading.cDMHead24.copyWith(
                              color: color.textColors.textBrand900,
                              fontSize: 36.sp),
                        ),
                        Hero(
                          tag: 'spacerNameField',
                          child: SizedBox(
                            height: hasKeyboard ? 20.h : 80.h,
                          ),
                        ),
                        CustomInputField(
                          label: locale.enterFullName,
                          hintText: locale.enterName,
                          controller: _nameController,
                          textStyle: textStyle.body.oRBody14,
                          borderRadius: 10.r,
                          hintTextStyle: textStyle.body.oRBody14
                              .copyWith(color: color.inputField.hintTextColor),
                          height: 50.h,
                          bgColor: color.inputField.bgActive,
                          prefixIcon: Assets.icons.userNew.svg(
                            width: 20.w,
                            height: 20.h,
                          ),
                          defaultBorderColor: color.inputField.greenBorder,
                          cursorColor: color.inputField.cursorColor,
                          showShadow: true,
                        ),
                      ],
                    ),
                  ),
                  BlocListener<SignUpFormBloc, SignUpFormState>(
                    listenWhen: (previous, current) =>
                        previous.name != current.name,
                    listener: (context, state) {
                      widget.router.navigateToWelcomeUser(
                        context: context,
                        userName: state.name ?? '',
                      );
                    },
                    child: CustomButton(
                      onPressed: _isNameValid
                          ? () {
                              context.read<SignUpFormBloc>().add(
                                    NameSignUpFormEvent(
                                      name: _nameController.text,
                                    ),
                                  );
                            }
                          : null,
                      borderRadius: 40.r,
                      buttonColor: _isNameValid
                          ? color.button.bgDark200
                          : color.button.bgGrey200,
                      height: 65.h,
                      width: double.infinity,
                      child: Text(
                        locale.tContinue,
                        style: textStyle.body.pMBody20.copyWith(
                          color: _isNameValid
                              ? color.textColors.textWhite
                              : color.textColors.textSoft400,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
