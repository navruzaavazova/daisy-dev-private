import 'dart:io';
import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class VoiceAssistantRemoteDataSource {
  const VoiceAssistantRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<AiCrudResponseDto> sendVoice({
    required String path,
  }) async {
    final fileName = path.split(Platform.pathSeparator).last;

    final formData = FormData.fromMap({
      'audio': await MultipartFile.fromFile(
        path,
        filename: fileName,
      ),
    });

    return _apiService.postObject(
      Endpoints.voiceCrud,
      body: formData,
      parser: ObjectParser(
        AiCrudResponseDto.fromJson,
      ),
    );
  }

  Future<AiCrudResponseDto> sendText(TextCrudRequestDto request){
    return _apiService.post(
      Endpoints.textCrud,
      body: request.toJson(),
      parser: ObjectParser(
        AiCrudResponseDto.fromJson,
      ),
    );

  }
}
