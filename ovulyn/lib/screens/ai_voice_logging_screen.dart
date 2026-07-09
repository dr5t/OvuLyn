import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import '../../core/ai_service.dart';

class AIVoiceLoggingScreen extends StatefulWidget {
  const AIVoiceLoggingScreen({super.key});

  @override
  State<AIVoiceLoggingScreen> createState() => _AIVoiceLoggingScreenState();
}

class _AIVoiceLoggingScreenState extends State<AIVoiceLoggingScreen> with SingleTickerProviderStateMixin {
  late stt.SpeechToText _speech;
  bool _isListening = false;
  String _text = 'Press the microphone and start speaking...';
  bool _isAnalyzing = false;
  List<String> _loggedSymptoms = [];
  
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);
  }
  
  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _listen() async {
    if (!_isListening) {
      bool available = await _speech.initialize(
        onStatus: (val) => debugPrint('onStatus: $val'),
        onError: (val) => debugPrint('onError: $val'),
      );
      if (available) {
        setState(() => _isListening = true);
        _speech.listen(
          onResult: (val) => setState(() {
            _text = val.recognizedWords;
          }),
        );
      }
    } else {
      setState(() => _isListening = false);
      _speech.stop();
      _analyzeSpeech();
    }
  }

  Future<void> _analyzeSpeech() async {
    if (_text.isEmpty || _text.contains('Press the microphone')) return;

    setState(() {
      _isAnalyzing = true;
    });

    final symptoms = await AIService().parseVoiceSymptoms(_text);

    if (mounted) {
      setState(() {
        _isAnalyzing = false;
        _loggedSymptoms = symptoms;
      });
      
      // Show success dialog
      showGeneralDialog(
        context: context,
        barrierDismissible: true,
        barrierLabel: 'Dismiss',
        pageBuilder: (ctx, anim1, anim2) {
          return Center(
            child: Material(
              color: Colors.transparent,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 32),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.check_circle, color: Colors.green, size: 64),
                    const SizedBox(height: 16),
                    const Text('Successfully Logged', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: symptoms.map((s) => Chip(
                        label: Text(s, style: const TextStyle(color: Colors.white)),
                        backgroundColor: Colors.purple,
                      )).toList(),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Voice Logging', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const Icon(Icons.record_voice_over, size: 64, color: Colors.purpleAccent),
            const SizedBox(height: 16),
            const Text(
              "Just tell Luna how you feel.",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              "\"I have severe cramps and feel really tired today.\"",
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600, fontStyle: FontStyle.italic),
              textAlign: TextAlign.center,
            ),
            
            const Spacer(),
            
            Container(
              padding: const EdgeInsets.all(24),
              width: double.infinity,
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withOpacity(0.05),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: theme.colorScheme.primary.withOpacity(0.2)),
              ),
              child: Text(
                _text,
                style: TextStyle(
                  fontSize: 18, 
                  color: _isListening ? theme.colorScheme.primary : Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            
            const SizedBox(height: 24),
            
            if (_isAnalyzing)
              const Column(
                children: [
                  CircularProgressIndicator(color: Colors.purple),
                  SizedBox(height: 16),
                  Text("Luna is analyzing your symptoms...", style: TextStyle(color: Colors.purple, fontWeight: FontWeight.bold)),
                ],
              )
            else
              GestureDetector(
                onTap: _listen,
                child: AnimatedBuilder(
                  animation: _pulseController,
                  builder: (context, child) {
                    return Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _isListening ? Colors.redAccent : theme.colorScheme.primary,
                        boxShadow: [
                          if (_isListening)
                            BoxShadow(
                              color: Colors.redAccent.withOpacity(0.4),
                              blurRadius: 20 * _pulseController.value,
                              spreadRadius: 10 * _pulseController.value,
                            )
                          else
                            BoxShadow(
                              color: theme.colorScheme.primary.withOpacity(0.4),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            )
                        ],
                      ),
                      child: Icon(
                        _isListening ? Icons.stop : Icons.mic,
                        color: Colors.white,
                        size: 40,
                      ),
                    );
                  },
                ),
              ),
              
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
