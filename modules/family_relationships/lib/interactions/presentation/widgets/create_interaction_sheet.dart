import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CreateInteractionSheet extends StatefulWidget {
  const CreateInteractionSheet(
      {super.key, this.module = const InteractionsDiModule()});

  final InteractionsDiModule module;

  @override
  State<CreateInteractionSheet> createState() => _CreateInteractionSheetState();
}

class _CreateInteractionSheetState extends State<CreateInteractionSheet> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _commentController = TextEditingController();
  EmotionType _selectedEmotion = EmotionType.happy;
  InteractionType _selectedInteraction = InteractionType.call;

  @override
  void dispose() {
    _nameController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.familyLocale;
    final textStyle = context.themes.textStyles;
    final color = context.themes.colors;

    return DiScopeWidget(
      module: widget.module,
      child: BlocDisposer<CreateInteractionBloc>(
          create: (context) => widget.module.get<CreateInteractionBloc>(),
          builder: (_, bloc) {
            return BlocProvider<CreateInteractionBloc>(
              create: (_) => bloc,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 20,
                ),
                child:
                    BlocConsumer<CreateInteractionBloc, CreateInteractionState>(
                  listener: (context, state) {
                    if (state.status.isSuccess) {
                      Navigator.of(context).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            locale.addInteractionSuccess,
                            style: textStyle.body.rBody14.copyWith(
                              color: color.textColors.textWhite,
                            ),
                          ),
                          backgroundColor: color.bgColors.bgDeepJungleGreen,
                        ),
                      );
                    }
                  },
                  builder: (context, state) {
                    return Column(
                      spacing: 12.h,
                      children: [
                        Text(
                          locale.createInteraction,
                          style: textStyle.body.sbBody16,
                        ),
                        TextInputField(
                          label: locale.contactName,
                          hintText: locale.contactName,
                          controller: _nameController,
                          maxLines: 1,
                          maxLength: 15,
                          maxLengthEnforcement: MaxLengthEnforcement.enforced,
                        ),
                        Row(
                          spacing: 20.h,
                          children: [
                            Text(
                              locale.emotion,
                              style: textStyle.body.sbBody16,
                            ),
                            Expanded(
                              child: EnumDropdown(
                                value: EmotionType.happy,
                                onChanged: (newValue) {
                                  _selectedEmotion =
                                      newValue ?? EmotionType.happy;
                                },
                                values: EmotionType.values,
                                labelBuilder: (emotion) {
                                  switch (emotion) {
                                    case EmotionType.happy:
                                      return locale.happy;
                                    case EmotionType.sad:
                                      return locale.sad;
                                    case EmotionType.angry:
                                      return locale.angry;
                                    case EmotionType.neutral:
                                      return locale.neutral;
                                    case EmotionType.excited:
                                      return locale.excited;
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                        Row(
                          spacing: 20.h,
                          children: [
                            Text(
                              locale.interactionType,
                              style: textStyle.body.sbBody16,
                            ),
                            Expanded(
                              child: EnumDropdown(
                                value: InteractionType.call,
                                onChanged: (newInteraction) {
                                  _selectedInteraction =
                                      newInteraction ?? InteractionType.call;
                                },
                                values: InteractionType.values,
                                labelBuilder: (interaction) {
                                  switch (interaction) {
                                    case InteractionType.call:
                                      return locale.call;
                                    case InteractionType.message:
                                      return locale.message;
                                    case InteractionType.email:
                                      return locale.email;
                                    case InteractionType.meeting:
                                      return locale.meeting;
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                        TextInputField(
                          label: locale.addComment,
                          hintText: locale.addComment,
                          controller: _commentController,
                          minLines: 1,
                          maxLines: 3,
                          maxLength: 100,
                          maxLengthEnforcement: MaxLengthEnforcement.enforced,
                        ),
                        CustomButton(
                          onPressed: () => context
                              .read<CreateInteractionBloc>()
                              .add(
                                SetCreateInteractionEvent(
                                  contactName: _nameController.text,
                                  interactionType:
                                      _selectedInteraction.interactionString,
                                  emotionalState: _selectedEmotion.nameString,
                                  comment: _commentController.text,
                                ),
                              ),
                          borderRadius: 8.r,
                          isLoading: state.status.isLoading,
                          buttonColor: color.button.bgPrimary,
                          height: 48.h,
                          width: double.infinity,
                          child: Text(
                            locale.create,
                            style: textStyle.body.sbBody20,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            );
          }),
    );
  }
}
