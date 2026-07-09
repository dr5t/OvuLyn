import 'package:google_generative_ai/google_generative_ai.dart';
import 'dart:typed_data';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AIService {
  static final AIService _instance = AIService._internal();
  factory AIService() => _instance;
  AIService._internal();

  GenerativeModel? _model;
  ChatSession? _chat;

  void initialize() {
    final apiKey = dotenv.env['GEMINI_API_KEY'] ?? '';
    if (apiKey.isNotEmpty && apiKey != 'your_gemini_api_key_here') {
      _model = GenerativeModel(
        model: 'gemini-1.5-flash',
        apiKey: apiKey,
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
        apiKey: dotenv.env['GEMINI_API_KEY'] ?? '',
      );
      final prompt = 'You are a menstrual health AI. Analyze this image of a user\'s skin. Identify if there are signs of acne or hormonal breakouts. Give a short, empathetic 2-sentence summary and a severity score out of 10.';
      final response = await visionModel.generateContent([
        Content.multi([
          TextPart(prompt),
          DataPart('image/jpeg', Uint8List.fromList(imageBytes)),
        ])
      ]);
      return response.text ?? "Unable to analyze the image.";
    } catch (e) {
      return "Error analyzing image: $e";
    }
  }

  // --- AI Journal Parsing ---
  Future<Map<String, dynamic>> parseJournalEntry(String journalText) async {
    if (_model == null) {
      // Mock parsing for demonstration if API key is missing
      await Future.delayed(const Duration(seconds: 1));
      
      String mockMood = "Neutral";
      List<String> mockSymptoms = [];
      String mockCategory = "Daily Check-in";
      
      final text = journalText.toLowerCase();
      if (text.contains("exhausted") || text.contains("tired")) {
        mockMood = "Fatigued";
        mockSymptoms.add("Fatigue");
        mockCategory = "Low Energy";
      }
      if (text.contains("sad") || text.contains("cry")) {
        mockMood = "Sad";
        mockCategory = "Emotional";
      }
      if (text.contains("cramp") || text.contains("pain")) {
        mockSymptoms.add("Cramps");
        mockCategory = "Pain/Discomfort";
      }

      return {
        "mood": mockMood,
        "symptoms": mockSymptoms,
        "category": mockCategory,
      };
    }

    try {
      final prompt = '''
Analyze this journal entry: "$journalText".
Extract the following information and return it in exactly this format with NO markdown or extra text, just 3 lines:
Mood: [Single word summarizing mood]
Symptoms: [Comma-separated list of physical/mental symptoms, or "None"]
Category: [A 2-3 word category like "High Stress", "Physical Pain", "Energetic"]
''';
      final response = await _model!.generateContent([Content.text(prompt)]);
      final text = response.text ?? "";
      
      String mood = "Neutral";
      List<String> symptoms = [];
      String category = "Daily Check-in";
      
      final lines = text.split('\n');
      for (final line in lines) {
        if (line.startsWith("Mood:")) mood = line.replaceFirst("Mood:", "").trim();
        if (line.startsWith("Symptoms:")) {
          final s = line.replaceFirst("Symptoms:", "").trim();
          if (s.toLowerCase() != "none") {
            symptoms = s.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
          }
        }
        if (line.startsWith("Category:")) category = line.replaceFirst("Category:", "").trim();
      }
      
      return {
        "mood": mood,
        "symptoms": symptoms,
        "category": category,
      };
    } catch (e) {
      return {
        "mood": "Unknown",
        "symptoms": [],
        "category": "Uncategorized",
      };
    }
  }
}
