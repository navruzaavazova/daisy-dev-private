import 'package:flow_engine/features/social/connections/data/dto/connections_list_dto.dart';
import 'package:network/network.dart';

/// `{success, message, data}` wrapper around the paginated list.
///
/// Mirrors the `TasksListResponse extends BaseResponse<...>` pattern but parses
/// by hand (no `json_serializable` in this module).
class ConnectionsListResponse extends BaseResponse<ConnectionsListDto> {
  const ConnectionsListResponse({
    required super.data,
    required super.success,
    required super.message,
  });

  factory ConnectionsListResponse.fromJson(Map<String, dynamic> json) {
    final rawData = json['data'];
    return ConnectionsListResponse(
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: rawData == null
          ? null
          : ConnectionsListDto.fromJson(rawData as Map<String, dynamic>),
    );
  }
}
