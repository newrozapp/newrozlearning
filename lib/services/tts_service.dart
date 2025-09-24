import 'package:flutter_tts/flutter_tts.dart';

class TtsService {
  final FlutterTts _tts = FlutterTts();
  bool _ready = false;

  Future<void> init({double pitch = 1.0, double rate = 0.4}) async {
    // Try Kurdish first, fall back to English if not present
    try {
      await _tts.setLanguage('ku');
    } catch (_) {
      try {
        await _tts.setLanguage('ku-KU');
      } catch (_) {
        await _tts.setLanguage('en-US');
      }
    }
    await _tts.setPitch(pitch);
    await _tts.setSpeechRate(rate);
    await _tts.awaitSpeakCompletion(true);
    _ready = true;
  }

  Future<void> speak(String text) async {
    if (!_ready) await init();
    if (text.trim().isEmpty) return;
    await _tts.stop();
    await _tts.speak(text);
  }

  Future<void> stop() async => _tts.stop();

  void dispose() {
    // Best-effort stop and mark as not ready
    _tts.stop();
    _ready = false;
  }
}
