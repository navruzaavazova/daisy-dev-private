import 'package:common_base/endpoints.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:network/network.dart';

class InteractionsRemoteDataSource {
  const InteractionsRemoteDataSource({
    required ApiService apiService,
  }) : _apiService = apiService;

  final ApiService _apiService;

  Future<InteractionResponseDto> createInteraction(
      CreateInteractionRequestDto request) async {
    return _apiService.post(
      Endpoints.interactionLogs,
      body: request.toJson(),
      parser: ObjectParser(
        InteractionResponseDto.fromJson,
      ),
    );
  }

  Future<void> deleteInteraction({
    required int id,
  }) async {
    return _apiService.get(
      '${Endpoints.interactionLogs}$id/',
    );
  }

  Future<InteractionResponseDto> editInteraction({
    required EditInteractionRequestDto request,
    required int id,
  }) async {
    return _apiService.put(
      '${Endpoints.interactionLogs}$id/',
      body: request.toJson(),
      parser: ObjectParser(
        InteractionResponseDto.fromJson,
      ),
    );
  }

  Future<GetInteractionsResponseDto> getInteractions(
      InteractionsQueryDto query) async {
    return _apiService.get(
      Endpoints.interactionLogs,
      params: query.toJson(),
      parser: ObjectParser(
        GetInteractionsResponseDto.fromJson,
      ),
    );
  }
}
