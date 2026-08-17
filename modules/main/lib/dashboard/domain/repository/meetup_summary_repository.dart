import 'package:main/dashboard/domain/models/category_summaries.dart';

/// Today's meet-ups for the green petal.
abstract interface class MeetupSummaryRepository {
  Future<MeetupSummary> getSummary(DateTime now);
}
