
import 'package:ai_assistant/ai_assistant.dart';

abstract interface class VoiceCrudRepository {
  /// Sends a voice command transcription to the server for processing
  Future<VoiceCrudModel> sendVoice(AudioPathUseCaseParams audioPath);
  Future<String?> start();
  Future<void> stop();
  Stream<double> getAmplitudeStream();
}
