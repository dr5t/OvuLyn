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

  // --- Voice Logging Parsing ---
  Future<List<String>> parseVoiceSymptoms(String transcript) async {
    if (_model == null) {
      // Mock parsing for demonstration if API key is missing
      if (transcript.toLowerCase().contains("cramp")) return ["Cramps", "Fatigue"];
      return ["Bloating"];
    }

    try {
      final prompt = 'Extract a comma-separated list of menstrual or mood symptoms from this text: "$transcript". Only return the symptoms, e.g. "Cramps, Headache, Fatigue".';
      final response = await _model!.generateContent([Content.text(prompt)]);
      final text = response.text ?? "";
      return text.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
    } catch (e) {
      return [];
    }
  }

  // --- Symptom Camera (Vision) ---
  Future<String> analyzeSkinImage(List<int> imageBytes) async {
    if (_model == null) {
      // Mock analysis for demonstration
      await Future.delayed(const Duration(seconds: 2));
      return "I've analyzed your photo. I detect a slight hormonal breakout along the jawline (Severity: 4/10). I'll log 'Acne' for you today. Remember to stay hydrated!";
    }

    try {
      final visionModel = GenerativeModel(
        model: 'gemini-1.5-pro',
        apiKey: _apiKey,
      );
      final prompt = 'You are a menstrual health AI. Analyze this image of a user\'s skin. Identify if there are signs of acne or hormonal breakouts. Give a short, empathetic 2-sentence summary and a severity score out of 10.';
      final response = await visionModel.generateContent([
        Content.multi([
          TextPart(prompt),
          DataPart('image/jpeg', imageBytes),
        ])
      ]);
      return response.text ?? "Unable to analyze the image.";
    } catch (e) {
      return "Error analyzing image: $e";
    }
  }
}
