import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/ai_service.dart';

class AICameraAnalysisScreen extends StatefulWidget {
  const AICameraAnalysisScreen({super.key});

  @override
  State<AICameraAnalysisScreen> createState() => _AICameraAnalysisScreenState();
}

class _AICameraAnalysisScreenState extends State<AICameraAnalysisScreen> {
  final ImagePicker _picker = ImagePicker();
  bool _isAnalyzing = false;
  String? _analysisResult;

  Future<void> _takePhoto() async {
    final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
    if (photo != null) {
      _analyzePhoto(photo);
    }
  }

  Future<void> _uploadPhoto() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      _analyzePhoto(image);
    }
  }

  Future<void> _analyzePhoto(XFile file) async {
    setState(() {
      _isAnalyzing = true;
      _analysisResult = null;
    });

    try {
      final bytes = await file.readAsBytes();
      final result = await AIService().analyzeSkinImage(bytes);
      
      if (mounted) {
        setState(() {
          _analysisResult = result;
          _isAnalyzing = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _analysisResult = "Failed to analyze photo.";
          _isAnalyzing = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Skin Tracker', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.face_retouching_natural, size: 80, color: Colors.purpleAccent),
            const SizedBox(height: 16),
            const Text(
              "Track hormonal changes through your skin.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              "Take a quick photo of your face or jawline. Luna AI will analyze breakout severity and automatically log symptoms like 'Acne'.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 48),
            
            if (_isAnalyzing) ...[
              const Center(child: CircularProgressIndicator(color: Colors.purple)),
              const SizedBox(height: 16),
              const Center(child: Text("Luna is analyzing your skin...", style: TextStyle(color: Colors.purple, fontWeight: FontWeight.bold))),
            ] else if (_analysisResult != null) ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.purple.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.purple.withOpacity(0.3)),
                ),
                child: Column(
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.auto_awesome, color: Colors.purple),
                        SizedBox(width: 8),
                        Text("Luna AI Analysis", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.purple)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(_analysisResult!, style: const TextStyle(fontSize: 15, height: 1.4)),
                  ],
                ),
              ),
            ] else ...[
              ElevatedButton.icon(
                onPressed: _takePhoto,
                icon: const Icon(Icons.camera_alt),
                label: const Text('Take Photo'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: _uploadPhoto,
                icon: const Icon(Icons.photo_library),
                label: const Text('Upload from Gallery'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: theme.colorScheme.primary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  side: BorderSide(color: theme.colorScheme.primary),
                ),
              ),
            ],
            
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
