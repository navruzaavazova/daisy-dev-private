/// Response for `POST /relationships/connections/`. Hand-parsed; we only need
/// to confirm success and surface the created connection id (under `data.id`).
class CreateConnectionResponse {
  const CreateConnectionResponse({
    required this.success,
    required this.message,
    required this.connectionId,
  });

  factory CreateConnectionResponse.fromJson(Map<String, dynamic> json) {
    final rawData = json['data'];
    return CreateConnectionResponse(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String?,
      connectionId:
          rawData is Map<String, dynamic> ? rawData['id'] as int? : null,
    );
  }

  final bool success;
  final String? message;
  final int? connectionId;
}
