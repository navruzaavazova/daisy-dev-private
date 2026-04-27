import 'package:flow_engine/flow_data.dart';
import 'package:flutter/material.dart' show TimeOfDay;

class Contact {
  const Contact({required this.id, required this.name, this.phone, this.email});

  final String id;
  final String name;
  final String? phone;
  final String? email;
}

class MeetingData extends FlowData {
  const MeetingData({
    this.subcategory,
    this.rawContactName,
    this.contact,
    this.scheduledDate,
    this.scheduledTime,
    this.location,
    this.notes,
    this.source = InputSource.keyboard,
  });

  final String? subcategory;
  final String? rawContactName;
  final Contact? contact;
  final DateTime? scheduledDate;
  final TimeOfDay? scheduledTime;
  final String? location;
  final String? notes;

  @override
  final InputSource source;

  MeetingData copyWith({
    String? subcategory,
    String? rawContactName,
    Contact? contact,
    DateTime? scheduledDate,
    TimeOfDay? scheduledTime,
    String? location,
    String? notes,
    InputSource? source,
  }) =>
      MeetingData(
        subcategory: subcategory ?? this.subcategory,
        rawContactName: rawContactName ?? this.rawContactName,
        contact: contact ?? this.contact,
        scheduledDate: scheduledDate ?? this.scheduledDate,
        scheduledTime: scheduledTime ?? this.scheduledTime,
        location: location ?? this.location,
        notes: notes ?? this.notes,
        source: source ?? this.source,
      );

  @override
  bool get isComplete =>
      subcategory != null &&
      contact != null &&
      scheduledDate != null &&
      scheduledTime != null;

  @override
  List<String> get missingRequiredStepIds => [
        if (subcategory == null) 'social.subcategory',
        if (contact == null) 'social.contact',
        if (scheduledDate == null) 'social.date',
        if (scheduledTime == null) 'social.time',
      ];

  @override
  Map<String, dynamic> toJson() => {
        'category': 'social',
        'subcategory': subcategory,
        'contact_id': contact?.id,
        'contact_name': contact?.name,
        'scheduled_date':
            scheduledDate?.toIso8601String().split('T').first,
        'scheduled_time': scheduledTime == null
            ? null
            : '${scheduledTime!.hour.toString().padLeft(2, '0')}:'
                '${scheduledTime!.minute.toString().padLeft(2, '0')}',
        'location': location,
        'notes': notes,
        'source': source.name,
      };
}
