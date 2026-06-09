import 'package:auth/auth.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OnboardingVoiceScreen extends StatefulWidget {
  const OnboardingVoiceScreen({
    super.key,
    required this.router,
  });

  final OnboardingVoiceRouter router;

  @override
  State<OnboardingVoiceScreen> createState() => _OnboardingVoiceScreenState();
}

class _OnboardingVoiceScreenState extends State<OnboardingVoiceScreen> {
  final _ageController = TextEditingController();
  final _ageFocusNode = FocusNode();
  bool _showKeyboardInput = false;

  @override
  void initState() {
    super.initState();
    _ageFocusNode.addListener(_handleFocusChange);
    _ageController.addListener(_onAgeTextChanged);
  }

  void _onAgeTextChanged() {
    setState(() {});
  }

  void _handleFocusChange() {
    if (!_ageFocusNode.hasFocus &&
        _ageController.text.trim().isEmpty &&
        _showKeyboardInput) {
      setState(() => _showKeyboardInput = false);
    }
  }

  void _openKeyboardInput() {
    if (!_showKeyboardInput) {
      setState(() => _showKeyboardInput = true);
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _ageFocusNode.requestFocus();
      }
    });
  }

  void _submitAge(String value) {
    if (value.trim().isEmpty) return;

    FocusScope.of(context).unfocus();
    context.read<SignUpFormBloc>().add(
          AgeSignUpFormEvent(
            age: int.parse(value),
          ),
        );
    widget.router.navigateToInteract(context);
  }

  @override
  void dispose() {
    _ageFocusNode.removeListener(_handleFocusChange);
    _ageController.removeListener(_onAgeTextChanged);
    _ageController.dispose();
    _ageFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;
    final locale = context.appLocale;
    final image = Assets.images;
    final icon = Assets.icons;
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    final hasKeyboard = keyboardHeight > 0;

    final ageEntered = _ageController.text.trim().isNotEmpty;
    final showNextButton = !hasKeyboard && ageEntered;

    return Scaffold(
      backgroundColor: color.bgColors.bgWhite,
      resizeToAvoidBottomInset: false,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => FocusScope.of(context).unfocus(),
        child: Stack(
        children: [
          Positioned.fill(
            child: image.bgSignIn.image(fit: BoxFit.cover),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding:
                        EdgeInsets.only(left: 12.h, right: 12.h, bottom: 14.w),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        locale.voice,
                        style: textStyle.heading.cDSBHead36.copyWith(
                          color: color.textColors.textBrand700,
                        ),
                      ),
                    ),
                  ),
                  Divider(
                    height: 1.h,
                    color: color.progressColors.lineGrey400,
                    indent: 12.w,
                    endIndent: 12.w,
                  ),
                  Expanded(
                    child: ListView(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(
                            top: hasKeyboard ? 24.h : 14.h,
                            bottom: hasKeyboard ? 24.h : 50.h,
                          ),
                          child: Hero(
                            tag: 'aiPetal',
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                              width: hasKeyboard ? 100 : 350,
                              height: hasKeyboard ? 100 : 350,
                              child: image.newAiPetal.image(
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 15.w),
                          child: hasKeyboard == false
                              ? Text(
                                  locale.youCanSpeakYourAge,
                                  textAlign: TextAlign.center,
                                  style: textStyle.body.gRBody20.copyWith(
                                    color: color.textColors.textBrand900,
                                    fontSize: 24.sp,
                                  ),
                                )
                              : SizedBox.shrink(),
                        ),
                        TextField(
                          textAlign: TextAlign.center,
                          controller: _ageController,
                          focusNode: _ageFocusNode,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.done,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          onSubmitted: _submitAge,
                          style: textStyle.body.cDBBody100.copyWith(
                            color: color.textColors.textBrand900,
                            fontSize: hasKeyboard ? 100.sp : 64.sp,
                          ),
                          cursorColor: color.inputField.cursorColor,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: color.colorTransparent.transparent,
                            hintStyle: textStyle.body.oRBody14.copyWith(
                              color: color.inputField.hintTextColor,
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 14.h,
                              horizontal: 16.w,
                            ),
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                          ),
                        ),
                        if (hasKeyboard == true)
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 15.w),
                            child: Text(
                              locale.youCanTypeYourAge,
                              textAlign: TextAlign.center,
                              style: textStyle.body.gRBody20.copyWith(
                                color: color.textColors.textBrand900,
                                fontSize: 24.sp,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomButton(
                        onPressed: () {},
                        borderRadius: 32.5,
                        buttonColor: color.button.brandMain,
                        height: 64.h,
                        width: 63.w,
                        child: icon.icMic01.svg(
                          width: 20.w,
                          height: 20.h,
                          color: color.button.bgSecondary,
                        ),
                      ),
                      // TODO: Realize voice chat
                      Text(
                        locale.listening,
                        style: textStyle.body.gRBody20,
                      ),
                      CustomButton(
                        onPressed: showNextButton
                            ? () => _submitAge(_ageController.text)
                            : _openKeyboardInput,
                        borderRadius: 32.5,
                        buttonColor: showNextButton
                            ? color.button.brandMain
                            : color.button.bgSecondary,
                        height: 64.h,
                        width: 63.w,
                        child: showNextButton
                            ? icon.arrowRight.svg(
                                width: 24.w,
                                height: 24.h,
                                colorFilter: ColorFilter.mode(
                                  color.button.bgSecondary,
                                  BlendMode.srcIn,
                                ),
                              )
                            : icon.icKeyboard.svg(
                                width: 24.w,
                                height: 24.h,
                              ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
        ),
      ),
    );
  }
}
