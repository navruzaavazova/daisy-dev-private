// ignore_for_file: always_use_package_imports

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'localization.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class L10nEn extends L10n {
  L10nEn([String locale = 'en']) : super(locale);

  @override
  String get familyRelationships => 'Family';

  @override
  String get activity => 'Activity';

  @override
  String get week => 'Week';

  @override
  String get month => 'Month';

  @override
  String get resentInteractions => 'Recent Interactions';

  @override
  String get upcoming => 'UPCOMING';

  @override
  String get family => 'Family';

  @override
  String get friends => 'Friends';

  @override
  String get parents => 'Parents';

  @override
  String get planMeetUp => 'Plan Meet-up';

  @override
  String get date => 'Date';

  @override
  String get time => 'Time';

  @override
  String get location => 'Location';

  @override
  String get notes => 'Notes';

  @override
  String get quickSuggestion => 'Quick Suggestion';

  @override
  String get update => 'Update';

  @override
  String get addLocation => 'Add location';

  @override
  String get addNotes => 'Add notes';

  @override
  String get sun => 'Sun';

  @override
  String get mon => 'Mon';

  @override
  String get tue => 'Tue';

  @override
  String get wed => 'Wed';

  @override
  String get thu => 'Thu';

  @override
  String get fri => 'Fri';

  @override
  String get sat => 'Sat';

  @override
  String get daysFor => 'days for...';

  @override
  String get events => 'events';

  @override
  String get addInteraction => 'Add Interaction';

  @override
  String get nohaveUpcomingEvents => 'You don\'t have any upcoming events';

  @override
  String get nohaveRecentInteractions =>
      'You don\'t have any recent interactions';

  @override
  String get createInteraction => 'Create Interaction';

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get noUpcomingEvents => 'No upcoming events';

  @override
  String get pleaseAddActivity => 'Please add activity, event to see tips';

  @override
  String get contactName => 'Contact Name';

  @override
  String get interactionType => 'Interaction Type';

  @override
  String get selectType => 'Select Type';

  @override
  String get call => 'Call';

  @override
  String get meeting => 'Meeting';

  @override
  String get message => 'Message';

  @override
  String get email => 'Email';

  @override
  String get emotion => 'Emotion';

  @override
  String get sad => 'Sad';

  @override
  String get happy => 'Happy';

  @override
  String get neutral => 'Neutral';

  @override
  String get excited => 'Excited';

  @override
  String get angry => 'Angry';

  @override
  String get addComment => 'Add Comment';

  @override
  String get create => 'Create';

  @override
  String get cancel => 'Cancel';

  @override
  String get requiredField => 'field is required';

  @override
  String get addInteractionSuccess => 'Interaction added successfully';

  @override
  String get failedAddInteraction => 'Failed to add interaction';

  @override
  String get addInteractionDisplayHere =>
      'Add an interaction to display it here';

  @override
  String get editRemove => 'Edit/Remove';

  @override
  String get interactions => 'Interactions';

  @override
  String get allInteraction => 'All interaction';

  @override
  String get failed => 'Failed to load interactions';

  @override
  String get loadMore => 'Load more';

  @override
  String get activityLevel => 'Activity Level';

  @override
  String get meetup => 'Meetup';

  @override
  String get planMeetup => 'Plan Meet-up';

  @override
  String get relationships => 'Relationships';

  @override
  String get add => 'Add';

  @override
  String get relatives => 'Relatives';

  @override
  String get upcomingEvents => 'Upcoming Events';

  @override
  String get meetupDescription =>
      'You haven\'t connected with Family in 2 weeks.';

  @override
  String get recentInteraction => 'Recent Interaction';

  @override
  String get weekly => 'Weekly';

  @override
  String get addMember => 'Add Member';

  @override
  String get fullName => 'Full Name';

  @override
  String get fullNameHint => 'Enter full name';

  @override
  String get emailAddress => 'Email Address';

  @override
  String get emailHint => 'name@example.com';

  @override
  String get phoneNumber => 'Phone Number';

  @override
  String get phoneHint => 'Enter phone number';

  @override
  String get avatarUrl => 'Avatar URL';

  @override
  String get avatarHint => 'Paste image link (optional)';

  @override
  String get save => 'Save';

  @override
  String get addMemberSuccess => 'You successfully added the member';

  @override
  String addConnectionSuccess(String category) {
    return 'You have successfully added the connection to the \"$category\"';
  }

  @override
  String get done => 'Done';

  @override
  String get nameRequired => 'Name is required';

  @override
  String get seeAll => 'See All';

  @override
  String get noActivityThisWeek => 'No activity this week.';

  @override
  String get couldNotLoadRelationships => 'Could not load relationships.';

  @override
  String get noRelationshipGroups => 'No relationship groups yet.';

  @override
  String get score => 'Score';

  @override
  String get retry => 'Retry';

  @override
  String get couldNotLoadEvents => 'Could not load events.';

  @override
  String get noUpcomingEventsYet => 'No upcoming events yet.';
}
