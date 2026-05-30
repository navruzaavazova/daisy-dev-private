import 'package:common_base/common_base.dart';
import 'package:flow_engine/features/social/connections/domain/models/connections_list_model.dart';
import 'package:flow_engine/features/social/connections/domain/models/connections_query_model.dart';
import 'package:flow_engine/features/social/connections/domain/repository/connections_repository.dart';

/// Wraps the repo call in the shared [UseCase] so errors surface as
/// `Result.failure(Failure)` instead of raw exceptions — same contract as
/// `GetTasksUseCase`.
class GetConnectionsUseCase
    extends UseCase<ConnectionsListModel, ConnectionsQueryModel> {
  const GetConnectionsUseCase({required ConnectionsRepository repository})
      : _repository = repository;

  final ConnectionsRepository _repository;

  @override
  Future<ConnectionsListModel> makeRequest(ConnectionsQueryModel params) {
    return _repository.getConnections(params);
  }
}
