import 'package:flow_engine/category_id.dart';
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

  @override
  List<FlowStep> get steps => const [
        SubcategoryStep(),
        ContactStep(),
        DateStep(),
        TimeStep(),
        LocationStep(),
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
        SubcategoryStep() => current.copyWith(subcategory: payload as String),
        ContactStep() => current.copyWith(contact: payload as Contact),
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
        SubcategoryStep() => data.subcategory == null,
        ContactStep() => data.contact == null,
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
        TimeStep() => const DateStep(),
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
            hint: data.rawContactName,
            extras: {
              if (data.subcategory != null) 'subcategory': data.subcategory!,
              if (data.rawContactName != null)
                'prefillQuery': data.rawContactName!,
            },
          ),
        DateStep() => StepConfig(
            question: 'When do you want to meet?',
            hint: data.contact != null ? 'With ${data.contact!.name}' : null,
          ),
        TimeStep() => const StepConfig(question: 'What time?'),
        LocationStep() => const StepConfig(
            question: 'Where will you meet?',
            ctaLabel: 'Add location',
            showSkip: true,
          ),
        NotesStep() => const StepConfig(
            question: 'Any notes to add?',
            ctaLabel: 'Add note',
            showSkip: true,
          ),
        _ => const StepConfig(question: ''),
      };
}
