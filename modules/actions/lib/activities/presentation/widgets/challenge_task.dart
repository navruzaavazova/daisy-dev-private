import 'package:common_base/common_base.dart';

class ChallengeTask {

  const ChallengeTask({
    required this.title,
    required this.status,
  });
  final String title;
  final ActionStatus status;
}
