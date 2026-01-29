import 'package:flutter_tts/flutter_tts.dart';

class TtsService {
  static final TtsService _instance = TtsService._internal();
  factory TtsService() => _instance;
  TtsService._internal();

  final FlutterTts _tts = FlutterTts();

  Future<void> init() async {
    await _tts.setLanguage('pt-BR');
    await _tts.setSpeechRate(0.45);
    await _tts.setPitch(1.0);
  }

  Future<void> speakTodo(String title, bool isDone) async {
    final status = isDone ? 'concluída' : 'pendente';
    await _tts.speak('Tarefa $title, $status');
  }

  Future<void> stop() async {
    await _tts.stop();
  }
}
