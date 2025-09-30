import 'dart:io';
import 'package:flutter/material.dart';
import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:permission_handler/permission_handler.dart';

class VoiceAssistantSheet extends StatefulWidget {
  const VoiceAssistantSheet({super.key});

  @override
  State<VoiceAssistantSheet> createState() => _VoiceAssistantSheetState();
}

class _VoiceAssistantSheetState extends State<VoiceAssistantSheet> {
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

          // Вейвформа
          BlocBuilder<VoiceRecordBloc, VoiceRecordState>(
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
                              Navigator.pop(
                                context,
                              );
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
          ),
          SizedBox(
            height: 16.h,
          ),
          BlocConsumer<VoiceCrudBloc, VoiceCrudState>(
            listener: (context, state) {
              if (state.status.isSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                 SnackBar(content: Text(state.voiceData?.detail ?? 'Success')),
                );
              } else if (state.status.isError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Error: ${state.error}")),
                );
              }
            },
            builder: (context, state) {
              if (state.status.isLoading) {
                return CircularProgressIndicator(
                  color: color.button.bgSecondary,
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }
}
