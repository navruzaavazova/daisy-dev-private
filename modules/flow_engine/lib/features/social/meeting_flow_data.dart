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
    this.subcategoryId,
    this.rawContactName,
    this.contacts = const [],
    this.title,
    this.scheduledDate,
    this.scheduledTime,
    this.location,
    this.notes,
    this.source = InputSource.keyboard,
  });

  final String? subcategory;

  /// Backend group id behind [subcategory] — carried for the later steps.
  final int? subcategoryId;
  final String? rawContactName;

  /// Selected attendees — the meet-up supports multiple people.
  final List<Contact> contacts;
  final String? title;
  final DateTime? scheduledDate;
  final TimeOfDay? scheduledTime;
  final String? location;
  final String? notes;

  @override
  final InputSource source;

  MeetingData copyWith({
    String? subcategory,
    int? subcategoryId,
    String? rawContactName,
    List<Contact>? contacts,
    String? title,
    DateTime? scheduledDate,
    TimeOfDay? scheduledTime,
    String? location,
    String? notes,
    InputSource? source,
  }) =>
      MeetingData(
        subcategory: subcategory ?? this.subcategory,
        subcategoryId: subcategoryId ?? this.subcategoryId,
        rawContactName: rawContactName ?? this.rawContactName,
        contacts: contacts ?? this.contacts,
        title: title ?? this.title,
        scheduledDate: scheduledDate ?? this.scheduledDate,
        scheduledTime: scheduledTime ?? this.scheduledTime,
        location: location ?? this.location,
        notes: notes ?? this.notes,
        source: source ?? this.source,
      );

  @override
  bool get isComplete =>
      subcategoryId != null &&
      contacts.isNotEmpty &&
      title != null &&
      scheduledDate != null &&
      scheduledTime != null;

  @override
  List<String> get missingRequiredStepIds => [
        // Gated on the group id, not the name — voice can preseed a category
        // label but the real group must still be picked to get its id.
        if (subcategoryId == null) 'social.subcategory',
        if (contacts.isEmpty) 'social.contact',
        if (scheduledDate == null) 'social.date',
        if (title == null) 'social.title',
        if (scheduledTime == null) 'social.time',
      ];

  @override
  Map<String, dynamic> toJson() => {
        'category': 'social',
        'subcategory': subcategory,
        'group_id': subcategoryId,
        'title': title,
        'related_people': contacts.map((c) => c.id).toList(),
        'contact_names': contacts.map((c) => c.name).toList(),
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
