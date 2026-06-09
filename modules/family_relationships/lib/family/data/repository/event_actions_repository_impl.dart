import 'package:family_relationships/family/data/data_source/event_actions_remote_data_source.dart';
import 'package:family_relationships/family/domain/repository/event_actions_repository.dart';

class EventActionsRepositoryImpl implements EventActionsRepository {
  const EventActionsRepositoryImpl({
    required EventActionsRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  final EventActionsRemoteDataSource _remoteDataSource;

  @override
  Future<void> completeEvent(int id) => _remoteDataSource.completeEvent(id);

  @override
  Future<void> logInteraction({
    required int personId,
    required String interactionType,
    required DateTime occurredAt,
    String? title,
    int? durationMinutes,
  }) =>
      _remoteDataSource.logInteraction(
        personId: personId,
        interactionType: interactionType,
        occurredAt: occurredAt,
        title: title,
        durationMinutes: durationMinutes,
      );
}
