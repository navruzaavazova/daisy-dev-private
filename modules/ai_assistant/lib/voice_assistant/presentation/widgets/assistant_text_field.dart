import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

class AssistantTextField extends StatefulWidget {
  const AssistantTextField({super.key});

  @override
  State<AssistantTextField> createState() => _AssistantTextFieldState();
}

class _AssistantTextFieldState extends State<AssistantTextField> with SingleTickerProviderStateMixin {
  late final TextEditingController _controller;
  bool _hasText = false;

  late final AnimationController _shakeController;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _controller.addListener(() {
      final hasText = _controller.text.trim().isNotEmpty;
      if (hasText != _hasText) {
        setState(() => _hasText = hasText);
      }
    });

    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _shakeController.dispose();
    super.dispose();
  }

  void _onIconPressed(BuildContext context) {
    if (_hasText) {
      context.read<TextCrudBloc>().add(
            SetTextCrudEvent(text: _controller.text),
          );
      _controller.clear();
    } else {
      showModalBottomSheet(
        context: context,
        builder: (sheetContext) => VoiceAssistantSheet(
          sheetContext: sheetContext,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;
    final icon = Assets.icons;
    final locale = context.aiLocale;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.inputField.bgActive,
        border: Border.all(
          color: color.inputField.greenBorder,
          width: 2.w,
        ),
        borderRadius: BorderRadius.circular(31.r),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          left: 15.w,
          right: 10.w,
        ),
        child: Row(
          spacing: 5.w,
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                style: textStyle.body.mBody14.copyWith(
                  color: color.textColors.textWarmBlack,
                ),
                cursorColor: color.inputField.cursorColor,
                cursorHeight: 14.h,
                minLines: 1,
                maxLines: null,
                keyboardType: TextInputType.multiline,
                textInputAction: TextInputAction.newline,
                decoration: InputDecoration(
                  hintStyle: textStyle.body.mBody14.copyWith(
                    color: color.textColors.textWarmBlack,
                  ),
                  hintText: locale.askSomething,
                  border: InputBorder.none,
                ),
              ),
            ),
            BlocConsumer<TextCrudBloc, TextCrudState>(
              listener: (context, state) {
                if (state.status.isError) {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        backgroundColor: color.bgColors.bgWarmBlack,
                        content: Text(
                          state.error?.message ?? locale.somethingWentWrong,
                          style: context.themes.textStyles.body.mBody14.copyWith(
                            color: color.textColors.textWhite,
                          ),
                        ),
                      ),
                    );
                  _shakeController.forward(from: 0);
                } else if (state.status.isSuccess) {
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        backgroundColor: color.bgColors.bgWarmBlack,
                        content: Text(
                          // Surface the backend job summary so the assistant's
                          // result is visible after a successful command.
                          state.aiData?.detail ?? '',
                          style:
                              context.themes.textStyles.body.mBody14.copyWith(
                            color: color.textColors.textWhite,
                          ),
                        ),
                      ),
                    );
                }
              },
              builder: (context, state) {
                final isLoading = state.status.isLoading;
                final isError = state.status.isError;

                Widget child;
                if (isLoading) {
                  child = SizedBox(
                    width: 20.w,
                    height: 20.h,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.w,
                      color: color.button.bgPrimary,
                    ),
                  );
                } else if (_hasText) {
                  child = icon.send.svg(
                    width: 24.w,
                    height: 24.h,
                    color: color.button.bgPrimary,
                  );
                } else {
                  child = icon.voiceIcon.svg(
                    width: 14.w,
                    height: 22.h,
                  );
                }

                final animatedChild = isError
                    ? AnimatedBuilder(
                        animation: _shakeController,
                        builder: (context, c) {
                          final offset = 6 *
                              (0.5 -
                                  (0.5 -
                                          Curves.elasticInOut.transform(
                                            _shakeController.value,
                                          ))
                                      .abs());
                          return Transform.translate(
                            offset: Offset(offset, 0),
                            child: c,
                          );
                        },
                        child: child,
                      )
                    : child;

                return IconButton(
                  onPressed: isLoading ? null : () => _onIconPressed(context),
                  splashRadius: 24.r,
                  icon: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    transitionBuilder: (c, anim) => FadeTransition(opacity: anim, child: c),
                    child: animatedChild,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
