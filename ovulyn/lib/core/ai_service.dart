import 'package:google_generative_ai/google_generative_ai.dart';

class AIService {
  static final AIService _instance = AIService._internal();
  factory AIService() => _instance;
  AIService._internal();

  // TODO: Replace with your actual Gemini API Key
  static const String _apiKey = 'YOUR_GEMINI_API_KEY_HERE';
  GenerativeModel? _model;
  ChatSession? _chat;

  void initialize() {
    if (_apiKey != 'YOUR_GEMINI_API_KEY_HERE') {
      _model = GenerativeModel(
        model: 'gemini-1.5-flash',
        apiKey: _apiKey,
        systemInstruction: Content.system("You are Luna, an empathetic and highly knowledgeable AI assistant embedded in the OvuLyn app. You help women understand their menstrual cycles, fertility, and reproductive health. Always be supportive, medical-grade but accessible, and clear that you are an AI and not a replacement for a doctor."),
      );
      _chat = _model?.startChat();
    }
  }

  Future<String> sendMessage(String message) async {
    if (_chat == null) {
      return "I'm currently resting! Please add your Gemini API Key in lib/core/ai_service.dart so we can chat.";
    }

    try {
      final response = await _chat!.sendMessage(Content.text(message));
      return response.text ?? "I didn't quite catch that.";
    } catch (e) {
      return "Oops, I encountered an error: $e";
    }
  }
}
