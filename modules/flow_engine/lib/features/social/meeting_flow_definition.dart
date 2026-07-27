import 'package:flow_engine/category_id.dart';
import 'package:flow_engine/features/social/groups/domain/models/social_group.dart';
import 'package:flow_engine/features/social/meeting_flow_data.dart';
import 'package:flow_engine/flow_definition.dart';
import 'package:flow_engine/flow_step.dart';
import 'package:flutter/material.dart' show TimeOfDay;

class SubcategoryStep extends FlowStep {
  const SubcategoryStep() : super(id: 'social.subcategory');
}

class ContactStep extends FlowStep {
  const ContactStep() : super(id: 'social.contact');
}

class MeetingTitleStep extends FlowStep {
  const MeetingTitleStep() : super(id: 'social.title');
}

class DateStep extends FlowStep {
  const DateStep() : super(id: 'social.date');
}

class TimeStep extends FlowStep {
  const TimeStep() : super(id: 'social.time');
}

class LocationStep extends FlowStep {
  const LocationStep() : super(id: 'social.location', isOptional: true);
}

class NotesStep extends FlowStep {
  const NotesStep() : super(id: 'social.notes', isOptional: true);
}

class MeetingFlowDefinition extends FlowDefinition<MeetingData> {
  const MeetingFlowDefinition();

  @override
  CategoryId get categoryId => CategoryId.social;

  // Review/confirm the meet-up before committing: the user reviews the details
  // and taps Confirm, then the success sheet is shown on FlowComplete.
  @override
  bool get requiresConfirmation => true;

  // The notes step is optional and trails the last required step (time). Opt in
  // so the engine still presents it after time instead of submitting straight
  // away — that's where the user adds notes / picks a quick suggestion.
  @override
  bool get collectsTrailingOptionalSteps => true;

  @override
  List<FlowStep> get steps => const [
        SubcategoryStep(),
        ContactStep(),
        DateStep(),
        MeetingTitleStep(),
        TimeStep(),
        NotesStep(),
      ];

  @override
  MeetingData get initialData => const MeetingData();

  @override
  MeetingData onStepCompleted(
    FlowStep step,
    MeetingData current,
    Object payload,
  ) =>
      switch (step) {
        SubcategoryStep() => switch (payload) {
            // Tapping a group tile carries both the display name and its id.
            final SocialGroup g =>
              current.copyWith(subcategory: g.name, subcategoryId: g.id),
            // Voice/preseeded paths may still supply just the label.
            final String s => current.copyWith(subcategory: s),
            _ => current,
          },
        ContactStep() => switch (payload) {
            final List<Contact> cs => current.copyWith(contacts: cs),
            // Defensive: a single contact (e.g. a legacy/voice path) still works.
            final Contact c => current.copyWith(contacts: [c]),
            _ => current,
          },
        MeetingTitleStep() => current.copyWith(title: payload as String),
        DateStep() => current.copyWith(scheduledDate: payload as DateTime),
        TimeStep() => current.copyWith(scheduledTime: payload as TimeOfDay),
        LocationStep() => current.copyWith(location: payload as String),
        NotesStep() => current.copyWith(notes: payload as String),
        _ => current,
      };

  @override
  FlowStep? nextStep(FlowStep current, MeetingData data) {
    if (data.missingRequiredStepIds.isNotEmpty) {
      final nextMissingId = data.missingRequiredStepIds.first;
      return steps.firstWhere((s) => s.id == nextMissingId);
    }
    final index = steps.indexOf(current);
    if (index < steps.length - 1) {
      final next = steps[index + 1];
      if (next.isOptional && canEnter(next, data)) return next;
    }
    return null;
  }

  @override
  bool canEnter(FlowStep step, MeetingData data) => switch (step) {
        // Keyed on the backend group id — a spoken/preseeded category name
        // isn't enough; the later steps need the resolved group id.
        SubcategoryStep() => data.subcategoryId == null,
        ContactStep() => data.contacts.isEmpty,
        MeetingTitleStep() => data.title == null,
        DateStep() => data.scheduledDate == null,
        TimeStep() => data.scheduledTime == null,
        LocationStep() => true,
        NotesStep() => true,
        _ => true,
      };

  @override
  FlowStep? recoveryFor(FlowStep failedStep, MeetingData data) =>
      switch (failedStep) {
        ContactStep() => const SubcategoryStep(),
        DateStep() => const ContactStep(),
        MeetingTitleStep() => const DateStep(),
        TimeStep() => const MeetingTitleStep(),
        _ => const SubcategoryStep(),
      };

  @override
  StepConfig configFor(FlowStep step, MeetingData data) => switch (step) {
        SubcategoryStep() => const StepConfig(
            question: 'With whom do you want to meet?',
            showBack: false,
          ),
        ContactStep() => StepConfig(
            question: 'Who specifically?',
            ctaLabel: 'Continue',
            hint: data.rawContactName,
            // The members list fills the screen — hide the petal for room.
            hidesPetal: true,
            extras: {
              if (data.subcategory != null) 'subcategory': data.subcategory!,
              if (data.rawContactName != null)
                'prefillQuery': data.rawContactName!,
            },
          ),
        MeetingTitleStep() => StepConfig(
            question: "What's the title?",
            ctaLabel: 'Continue',
            hint: 'Add a title',
            extras: {
              // Short meet-up titles are fine — relax the tasks 3-word rule.
              'minWords': 1,
              if (data.scheduledDate != null)
                'selectedDate': data.scheduledDate!,
              if (data.title != null) 'currentTitle': data.title!,
            },
          ),
        DateStep() => StepConfig(
            question: 'When do you want to meet?',
            hint: data.contacts.isEmpty
                ? null
                : 'With ${data.contacts.map((c) => c.name).join(', ')}',
          ),
        TimeStep() => const StepConfig(
            question: 'What time do you want to meet?',
            ctaLabel: 'Continue',
          ),
        LocationStep() => const StepConfig(
            question: 'Where will you meet?',
            ctaLabel: 'Add location',
            showSkip: true,
          ),
        // Dedicated notes + quick-suggestion step. Hides the petal so the
        // notes field and the suggestion grid get the full pane (and can
        // scroll). The widget seeds itself from `data.notes` directly.
        NotesStep() => const StepConfig(
            question: 'Do you want to add any note for this meetup?',
            ctaLabel: 'Add note',
            hint: 'Add a note',
            hidesPetal: true,
          ),
        _ => const StepConfig(question: ''),
      };
}
