import 'dart:io';

import 'package:ai_assistant/ai_assistant.dart';
import 'package:common_base/common_base.dart';
import 'package:network/network.dart';

class VoiceAssistantRemoteDataSource {
    const VoiceAssistantRemoteDataSource({required ApiService apiService})
      : _apiService = apiService;

  final ApiService _apiService;

  Future<VoiceCrudResponseDto> sendVoice({
    required String path,
  }) async {
    return _apiService.post(
      Endpoints.voiceCrud,
      body: {
        'audio_file': MultipartFile.fromFile(
          path,
          filename: path.split(Platform.pathSeparator).last,
        ),
      },
      options: Options(
        headers: {
          'Content-Type': 'multipart/form-data',
        },
      ),
    );
  }

}