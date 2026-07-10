import 'package:main/home_summary/domain/formatting.dart';
import 'package:main/home_summary/domain/models/home_summary_result.dart';
import 'package:main/home_summary/domain/models/snapshot_item.dart';
import 'package:main/home_summary/domain/models/summary_snapshot.dart';

/// How many records a hand-written sentence will name before it stops reading
/// like a sentence.
const _maxNamed = 2;

/// What Daisy says when she could not load the day.
///
/// Soft, and in her voice. The summary is ambient — nobody asked for it — so a
/// red error card here would be worse than the problem. `FailureView` and
/// `showFailureSnackBar` are for actions the user initiated and that failed.
const daisyCannotSeeYourDay =
    "I can't see your day right now. Pull down and I'll try again.";

/// What Daisy says before there is anything to summarise.
///
/// Distinct from the clear-day copy on purpose. "Nothing needs you right now"
/// implies we looked at your things and found them handled — a promise we can't
/// make to someone who has no things yet. This one names the next step instead.
const daisyFirstRunWelcome = "You're all set to begin. Add tasks, schedule "
    'meetings, and track your activity to see your daily overview here.';

/// Chooses the sentence for whatever state we're in.
///
/// Pure, so the one decision that matters — never claim the day is clear when
/// we simply could not look — is covered by tests rather than by a screenshot.
List<SummarySegment> sentenceFor({
  required SummarySnapshot? snapshot,
  required HomeSummaryResult? result,
  required DateTime now,
  bool isFirstRun = false,
}) {
  // Nothing at all: no cache, and the projection blew up.
  if (snapshot == null) {
    return const [SummarySegment.text(daisyCannotSeeYourDay)];
  }

  // We found nothing to say AND a source failed, so we cannot honestly claim
  // the day is clear. Partial results are fine — they read as true, just shorter.
  if (snapshot.isDegraded && snapshot.highlights.isEmpty) {
    return const [SummarySegment.text(daisyCannotSeeYourDay)];
  }

  // Deliberately *below* both failure guards: a brand-new user who is offline on
  // their first launch has an empty, degraded snapshot. Welcoming them to an app
  // we could not actually read would be a lie dressed as onboarding.
  //
  // Tests `isEmpty` (all items) rather than `highlights.isEmpty`, so a user who
  // has only synced health metrics has already begun and is never onboarded.
  if (isFirstRun && snapshot.isEmpty) {
    return const [SummarySegment.text(daisyFirstRunWelcome)];
  }

  return [
    ...result?.segments ?? deterministicSentence(snapshot, now),
    ...healthSentence(snapshot),
  ];
}

/// Builds the sentence in Dart, with no model involved.
///
/// This is a complete, correct render on its own — used before the model
/// answers, when it fails, when offline, when no API key is configured, and
/// whenever the model breaks the urgent-first guarantee.
List<SummarySegment> deterministicSentence(
  SummarySnapshot snapshot,
  DateTime now,
) {
  final named = snapshot.highlights.take(_maxNamed).toList(growable: false);
  if (named.isEmpty) {
    return [
      SummarySegment.text(
        "Nothing needs you right now — enjoy your ${timeBucketOf(now)}.",
      ),
    ];
  }

  // "You've got", not "You have": this is Daisy talking, not a scheduler.
  final segments = <SummarySegment>[const SummarySegment.text("You've got ")];

  for (var index = 0; index < named.length; index++) {
    if (index > 0) {
      segments.add(
        SummarySegment.text(index == named.length - 1 ? ', and then ' : ', '),
      );
    }
    segments.add(segmentFor(named[index]));

    final timing = relativeLabel(named[index], now);
    if (timing.isNotEmpty) segments.add(SummarySegment.text(' $timing'));
  }

  segments.add(const SummarySegment.text('.'));
  return segments;
}

/// The trailing health clause. Written in Dart because health metrics never
/// reach the model — sending HealthKit-derived data to a third party is an App
/// Store 5.1.3 risk. Goal comparison is arithmetic, so keeping it local costs
/// us nothing.
List<SummarySegment> healthSentence(SummarySnapshot snapshot) {
  final metrics = snapshot.metrics.take(2).toList(growable: false);
  if (metrics.isEmpty) return const [];

  final segments = <SummarySegment>[const SummarySegment.text(" You're at ")];

  for (var index = 0; index < metrics.length; index++) {
    if (index > 0) segments.add(const SummarySegment.text(' and '));
    segments.add(segmentFor(metrics[index]));
  }

  segments.add(SummarySegment.text(_closingFor(metrics)));
  return segments;
}

/// Closes the health clause, celebrating a met goal by name.
///
/// Only *met* goals are named. A shortfall already shows as "320 of 500 kcal";
/// adding "you're behind" would turn an ambient greeting into a reprimand.
String _closingFor(List<SnapshotItem> metrics) {
  for (final metric in metrics) {
    if (metric.isGoalMet) {
      return " so far today — that's your ${metric.title} goal met.";
    }
  }
  return ' so far today.';
}

/// Binds a snapshot item into a tappable, icon-prefixed phrase.
///
/// Metrics read as their value ("8,432 steps"), or as progress when the user
/// set a goal ("320 of 500 kcal"); everything else reads as its title. Urgency
/// and navigation always come from the item, never from words.
SummarySegment segmentFor(SnapshotItem item, {String? phrase}) =>
    SummarySegment.item(
      text: phrase ?? _defaultPhrase(item),
      kind: item.kind,
      urgency: item.urgency,
      nav: item.nav,
      recordId: item.recordId,
      subtitle: item.subtitle,
    );

String _defaultPhrase(SnapshotItem item) {
  if (item.kind != SnapItemKind.metric) return item.title;

  final value = item.value;
  final unit = item.unit;
  if (value == null) return item.title;

  final suffix = unit == null ? '' : ' $unit';

  // Once the goal is met, naming it again ("10,000 of 10,000") reads as a
  // ledger. Just say what they did.
  if (!item.hasGoal || item.isGoalMet) {
    return '${_number(value)}$suffix';
  }

  return '${_number(value)} of ${_number(item.target!)}$suffix';
}

/// Renders a metric for a sentence: grouped thousands, one decimal only when
/// the value actually has one. "8432 steps" is data; "8,432 steps" is writing.
String _number(num value) {
  if (value != value.roundToDouble()) return value.toStringAsFixed(1);

  final digits = value.round().abs().toString();
  final buffer = StringBuffer(value.isNegative ? '-' : '');
  for (var index = 0; index < digits.length; index++) {
    if (index > 0 && (digits.length - index) % 3 == 0) buffer.write(',');
    buffer.write(digits[index]);
  }
  return buffer.toString();
}
