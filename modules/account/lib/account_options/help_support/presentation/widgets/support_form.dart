import 'package:account/account.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';

/// Форма обращения в поддержку: тема, email для ответа и текст сообщения.
class SupportForm extends StatefulWidget {
  const SupportForm({
    super.key,
    required this.onSubmit,
    this.initialEmail,
    this.isSending = false,
    this.errorMessage,
  });

  final void Function({
    required SupportTopic topic,
    required String email,
    required String message,
  }) onSubmit;

  /// Email из профиля, подставляется в поле при открытии.
  final String? initialEmail;
  final bool isSending;
  final String? errorMessage;

  @override
  State<SupportForm> createState() => _SupportFormState();
}

class _SupportFormState extends State<SupportForm> {
  static final _emailRegex = RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$');
  static const _minMessageLength = 10;

  late final TextEditingController _emailController;
  late final TextEditingController _messageController;

  SupportTopic _topic = SupportTopic.general;
  String? _emailError;
  String? _messageError;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.initialEmail ?? '');
    _messageController = TextEditingController();
  }

  @override
  void didUpdateWidget(covariant SupportForm oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Профиль подтягивается асинхронно: подставляем email, пока поле не тронуто.
    if (oldWidget.initialEmail != widget.initialEmail && _emailController.text.isEmpty) {
      _emailController.text = widget.initialEmail ?? '';
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _submit() {
    final email = _emailController.text.trim();
    final message = _messageController.text.trim();

    final emailError = email.isEmpty
        ? 'Enter your email'
        : !_emailRegex.hasMatch(email)
            ? 'Enter a valid email'
            : null;
    final messageError = message.length < _minMessageLength
        ? 'Describe the problem in at least $_minMessageLength characters'
        : null;

    setState(() {
      _emailError = emailError;
      _messageError = messageError;
    });

    if (emailError != null || messageError != null) return;

    FocusScope.of(context).unfocus();
    widget.onSubmit(topic: _topic, email: email, message: message);
  }

  @override
  Widget build(BuildContext context) {
    final color = context.themes.colors;
    final textStyle = context.themes.textStyles;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Topic',
          style: textStyle.body.sfSBBody16,
        ),
        SizedBox(height: 8.h),
        SupportTopicDropdown(
          value: _topic,
          onChanged: (topic) => setState(() => _topic = topic),
        ),
        SizedBox(height: 20.h),
        Text(
          'Email for the reply',
          style: textStyle.body.sfSBBody16,
        ),
        SizedBox(height: 8.h),
        CustomInputField(
          controller: _emailController,
          hintText: 'you@example.com',
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          bgColor: color.button.bgSub300,
          defaultBorderColor: color.button.bgSecondary,
          cursorColor: color.inputField.cursorColor,
          textStyle: textStyle.body.sfRBody14,
          hintTextStyle: textStyle.body.sfRBody14.copyWith(
            color: color.textColors.textGray600,
          ),
          validationState: _emailError == null ? ValidationState.normal : ValidationState.invalid,
          errorText: _emailError,
          onChanged: (_) {
            if (_emailError != null) setState(() => _emailError = null);
          },
        ),
        SizedBox(height: 20.h),
        Text(
          'Message',
          style: textStyle.body.sfSBBody16,
        ),
        SizedBox(height: 8.h),
        CommonContainer(
          width: double.infinity,
          borderRadius: 16.r,
          borderColor: _messageError == null ? color.button.bgSecondary : color.inputField.borderError,
          bgColor: color.button.bgSub300,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 6.h,
            ),
            child: TextField(
              controller: _messageController,
              minLines: 4,
              maxLines: 8,
              maxLength: 1000,
              cursorColor: color.inputField.cursorColor,
              style: textStyle.body.sfRBody14,
              keyboardType: TextInputType.multiline,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                border: InputBorder.none,
                counterStyle: textStyle.body.sfRBody12.copyWith(
                  color: color.textColors.textGray600,
                ),
                hintText: 'Tell us what happened',
                hintStyle: textStyle.body.sfRBody14.copyWith(
                  color: color.textColors.textGray600,
                ),
              ),
              onChanged: (_) {
                if (_messageError != null) setState(() => _messageError = null);
              },
            ),
          ),
        ),
        if (_messageError != null)
          Padding(
            padding: EdgeInsets.only(top: 6.h),
            child: Text(
              _messageError!,
              style: textStyle.body.sfRBody12.copyWith(
                color: color.textColors.textRed400,
              ),
            ),
          ),
        if (widget.errorMessage != null)
          Padding(
            padding: EdgeInsets.only(top: 12.h),
            child: Text(
              widget.errorMessage!,
              style: textStyle.body.sfRBody14.copyWith(
                color: color.textColors.textRed400,
              ),
            ),
          ),
        SizedBox(height: 20.h),
        PrimarySolidButton(
          label: 'Send request',
          isLoading: widget.isSending,
          onPressed: widget.isSending ? null : _submit,
        ),
      ],
    );
  }
}
