import 'package:flow_engine/features/social/connections/domain/models/connection_model.dart';

/// Paginated domain result. `hasNext` drives infinite scroll in the picker.
class ConnectionsListModel {
  const ConnectionsListModel({
    required this.count,
    required this.results,
    this.next,
    this.previous,
  });

  final int count;
  final String? next;
  final String? previous;
  final List<ConnectionModel> results;

  bool get hasNext => next != null && next!.isNotEmpty;

  ConnectionsListModel copyWith({
    int? count,
    String? next,
    String? previous,
    List<ConnectionModel>? results,
  }) =>
      ConnectionsListModel(
        count: count ?? this.count,
        next: next ?? this.next,
        previous: previous ?? this.previous,
        results: results ?? this.results,
      );
}
