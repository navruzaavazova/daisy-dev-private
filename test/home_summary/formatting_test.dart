import 'package:flutter_test/flutter_test.dart';
import 'package:main/home_summary/domain/formatting.dart';

void main() {
  final afternoon = DateTime(2026, 7, 10, 12, 26);

  group('greetingLead', () {
    test('strips trailing punctuation the model adds', () {
      // Observed on device: the model returned "Good afternoon!", which rendered
      // as "Good afternoon!, string".
      expect(greetingLead('Good afternoon!', afternoon), 'Good afternoon');
      expect(greetingLead('Hey there...', afternoon), 'Hey there');
      expect(greetingLead('Evening,', afternoon), 'Evening');
      expect(greetingLead('Rise and shine.', afternoon), 'Rise and shine');
    });

    test('leaves clean greetings untouched', () {
      expect(greetingLead('Good afternoon', afternoon), 'Good afternoon');
      expect(greetingLead('  Hope your day is going well  ', afternoon),
          'Hope your day is going well');
    });

    test('keeps internal punctuation', () {
      expect(greetingLead("Well, hello!", afternoon), 'Well, hello');
    });

    test('falls back to the deterministic greeting when empty', () {
      expect(greetingLead('', afternoon), 'Good afternoon');
      expect(greetingLead('!!!', afternoon), 'Good afternoon');
    });
  });

  group('shortLabel', () {
    test('leaves a normal title alone', () {
      expect(shortLabel('Standup'), 'Standup');
      expect(shortLabel('  Party with friend  '), 'Party with friend');
    });

    test('clips a long title on a word boundary', () {
      // Observed on device: a title this long turned the sentence into a wall.
      const long = 'Fix bug related to the time and date when audio input';
      final short = shortLabel(long);

      expect(short.length, lessThanOrEqualTo(29));
      expect(short, endsWith('…'));
      expect(long, startsWith(short.substring(0, short.length - 1).trim()));
      // Broke on a space, not mid-word.
      expect(short, 'Fix bug related to the time…');
    });

    test('clips mid-word rather than leaving a stub', () {
      final short =
          shortLabel('Supercalifragilisticexpialidociousness matters');

      expect(short, endsWith('…'));
      expect(short.length, lessThanOrEqualTo(29));
    });
  });

  group('timeBucketOf', () {
    test('maps hours to buckets', () {
      expect(timeBucketOf(DateTime(2026, 7, 10, 8)), 'morning');
      expect(timeBucketOf(DateTime(2026, 7, 10, 12)), 'afternoon');
      expect(timeBucketOf(DateTime(2026, 7, 10, 19)), 'evening');
      expect(timeBucketOf(DateTime(2026, 7, 10, 23)), 'night');
    });
  });
}
