import 'dart:io';
import 'package:flutter/material.dart';
import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:permission_handler/permission_handler.dart';

class VoiceAssistantSheet extends StatefulWidget {
  const VoiceAssistantSheet({
    super.key,
    required this.sheetContext,
  });
  final BuildContext sheetContext;

  @override
  State<VoiceAssistantSheet> createState() => _VoiceAssistantSheetState();
}

class _VoiceAssistantSheetState extends State<VoiceAssistantSheet> {
  final TextEditingController _textController = TextEditingController();

  @override
  void initState() {
    super.initState();
    requestMicPermission();
  }

  Future<bool> requestMicPermission() async {
    final status = await Permission.microphone.request();
    return status.isGranted;
  }

  String _formatDuration(Duration d) {
    return "${d.inMinutes.remainder(60).toString().padLeft(2, '0')}:"
        "${(d.inSeconds % 60).toString().padLeft(2, '0')}:"
        "${(d.inMilliseconds % 1000 ~/ 10).toString().padLeft(2, '0')}";
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.aiLocale;
    final color = context.themes.colors;
    final icon = Assets.icons;
    final textStyle = context.themes.textStyles;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 35.h,
      ),
      decoration: BoxDecoration(
        border: Border.all(
          color: color.button.bgPrimary,
        ),
        color: color.bgColors.bgWarmBlack,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(
            16.r,
          ),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "${locale.example}: ${locale.eventExample1}",
            style: textStyle.body.sbBody14,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20.h),
          BlocBuilder<VoiceCrudBloc, VoiceCrudState>(
              builder: (context, voiceCrudState) {
            final isTranscribed = voiceCrudState.status.isSuccess;
            if (voiceCrudState.status.isLoading) {
              return Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: 5.h,
                      top: 5.h,
                    ),
                    child: Text(
                      "Edit your command",
                      style: textStyle.body.sbBody20,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 20.h),
                    child: CircularProgressIndicator(
                      color: color.button.bgSecondary,
                    ),
                  ),
                ],
              );
            }

            if (isTranscribed) {
              if (_textController.text.isEmpty) {
                _textController.text = voiceCrudState.text ?? "";
              }

              return Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: 5.h,
                      top: 5.h,
                    ),
                    child: Text(
                      "Edit your command",
                      style: textStyle.body.sbBody20,
                    ),
                  ),
                  TextField(
                    controller: _textController,
                    maxLines: 4,
                    style: textStyle.body.sbBody16.copyWith(
                      color: color.textColors.textWhite,
                    ),
                    cursorColor: color.button.bgPrimary,
                    decoration: InputDecoration(
                      hintText: "Edit your command",
                      hintStyle: textStyle.body.rBody14.copyWith(
                        color:
                            color.textColors.textWhite.withValues(alpha: 0.5),
                      ),
                      filled: true,
                      fillColor: color.bgColors.bgWarmBlack,
                      focusedBorder: InputBorder.none,
                      focusColor: color.bgColors.bgDeepJungleGreen,
                      border: OutlineInputBorder(
                        borderSide:
                            BorderSide(color: color.bgColors.bgDeepJungleGreen),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                  ),
                  SizedBox(height: 12.h),
                  BlocBuilder<TextCrudBloc, TextCrudState>(
                    builder: (context, textState) {
                      final isLoading = textState.status.isLoading;
                      final isSuccess = textState.status.isSuccess;

                      return GestureDetector(
                        onTap: isLoading
                            ? null
                            : () {
                                context.read<TextCrudBloc>().add(
                                      SetTextCrudEvent(
                                          text: _textController.text),
                                    );
                              },
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 14.h),
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: isLoading
                                ? color.button.bgPrimary.withOpacity(0.6)
                                : color.button.bgPrimary,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Center(
                            child: isLoading
                                ? SizedBox(
                                    width: 22.w,
                                    height: 22.h,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: color.textColors.textWhite,
                                    ),
                                  )
                                : Text(
                                    isSuccess ? "Successfully sent" : "Send",
                                    style: textStyle.body.sbBody16.copyWith(
                                      color: color.textColors.textWhite,
                                    ),
                                  ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              );
            }

            // Вейвформа
            return BlocBuilder<VoiceRecordBloc, VoiceRecordState>(
              builder: (context, state) {
                final recordBloc = context.read<VoiceRecordBloc>();
                final wave = state.waveData ?? [];
                final d = state.duration ?? Duration.zero;
                final isIdle = state.status == VoiceStatus.idle;
                final isRecording = state.status == VoiceStatus.recording;
                final isFinished = state.status == VoiceStatus.finished;

                return Column(
                  children: [
                    // Waveform controlling
                    if (isRecording || isFinished)
                      Waveform(wave: wave)
                    else
                      SizedBox(height: 60.h),

                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      child: Text(
                        locale.tryToSay,
                        style: textStyle.body.rBody14.copyWith(
                          color:
                              color.textColors.textWhite.withValues(alpha: 0.7),
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: isIdle
                              ? null
                              : () {
                                  recordBloc.add(const ResetRecord());
                                },
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: color.button.bgSecondary.withValues(
                                  alpha: 0.7,
                                ),
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 20.w,
                                vertical: 16.h,
                              ),
                              child: icon.iconDelete.svg(
                                width: 32.w,
                                height: 32.h,
                                color: isIdle
                                    ? color.textColors.textWhite
                                        .withValues(alpha: 0.7)
                                    : color.textColors.textWhite,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 170.w,
                          child: Text(
                            _formatDuration(d),
                            textAlign: TextAlign.center,
                            style: textStyle.body.sbBody32.copyWith(
                              color: isIdle
                                  ? color.textColors.textWhite.withValues(
                                      alpha: 0.5,
                                    )
                                  : color.textColors.textDarkPastelGreen,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            if (isIdle) {
                              recordBloc.add(StartRecord());
                            } else if (isRecording) {
                              recordBloc.add(StopRecord());
                            } else if (isFinished) {
                              if (state.filePath != null) {
                                final realFile = File(state.filePath!);
                                if (realFile.existsSync()) {
                                  context
                                      .read<VoiceCrudBloc>()
                                      .add(SetVoiceCrudEvent(file: realFile));
                                }
                                recordBloc.add(ResetRecord());
                              }
                            }
                          },
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isRecording || isFinished
                                  ? color.button.bgPrimary
                                  : color.colorTransparent.transparent,
                              border: isIdle
                                  ? Border.all(
                                      color: color.button.bgPrimary, width: 2)
                                  : null,
                            ),
                            child: isIdle || isRecording
                                ? Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 22.w,
                                      vertical: 16.h,
                                    ),
                                    child: icon.voiceIcon.svg(
                                      width: 20.w,
                                      height: 32.h,
                                      color: isRecording
                                          ? color.button.bgSecondary
                                          : color.button.bgPrimary,
                                    ),
                                  )
                                : Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 17.w,
                                      vertical: 21.h,
                                    ),
                                    child: icon.iconDone.svg(
                                      width: 31.w,
                                      height: 23.h,
                                      color: color.textColors.textWhite,
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            );
          }),
          SizedBox(
            height: 16.h,
          ),
          BlocListener<TextCrudBloc, TextCrudState>(
            listener: (context, state) {
              if (state.status.isSuccess) {
                context.read<VoiceCrudBloc>().add(const VoiceResetRecord());
                context.read<VoiceRecordBloc>().add(const ResetRecord());
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    backgroundColor: color.bgColors.bgWarmBlack,
                    title: Text(
                      state.aiData?.transcription ??
                          "The text command has not been processed",
                      textAlign: TextAlign.center,
                      style: textStyle.body.sbBody16.copyWith(
                        color: color.textColors.textWhite,
                      ),
                    ),
                    content: Text(
                      state.aiData?.success == true
                          ? "Success created"
                          : "Couldn't create event or activity",
                      textAlign: TextAlign.center,
                      style: textStyle.body.rBody14.copyWith(
                        color:
                            color.textColors.textWhite.withValues(alpha: 0.7),
                      ),
                    ),
                  ),
                );

                Future.delayed(Duration(seconds: 5), () {
                  Navigator.pop(context);

                  Navigator.pop(widget.sheetContext);
                });
              }
            },
            child: SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
