import 'package:flow_engine/features/social/connections/data/dto/connection_dto.dart';
import 'package:flow_engine/features/social/connections/data/dto/connections_list_dto.dart';
import 'package:flow_engine/features/social/connections/domain/models/connection_model.dart';
import 'package:flow_engine/features/social/connections/domain/models/connections_list_model.dart';

extension ConnectionMapper on ConnectionDto {
  ConnectionModel toEntity() => ConnectionModel(
        id: id,
        personId: person.id,
        name: person.name,
        email: person.email,
        phone: person.phone,
        avatar: person.avatar,
        type: type,
        typeDisplay: typeDisplay,
        notes: notes,
        interactionScore: interactionScore,
        lastContactedAt: lastContactedAt,
      );
}

extension ConnectionsListMapper on ConnectionsListDto {
  ConnectionsListModel toEntity() => ConnectionsListModel(
        count: count,
        next: next,
        previous: previous,
        results: results.map((e) => e.toEntity()).toList(),
      );
}
