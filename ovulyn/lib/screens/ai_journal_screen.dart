import 'package:flutter/material.dart';
import '../../core/ai_service.dart';

class AIJournalScreen extends StatefulWidget {
  const AIJournalScreen({super.key});

  @override
  State<AIJournalScreen> createState() => _AIJournalScreenState();
}

class _AIJournalScreenState extends State<AIJournalScreen> {
  final TextEditingController _controller = TextEditingController();
  bool _isAnalyzing = false;
  Map<String, dynamic>? _analysisResult;

  Future<void> _analyzeJournal() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    FocusScope.of(context).unfocus();
    setState(() {
      _isAnalyzing = true;
      _analysisResult = null;
    });

    final result = await AIService().parseJournalEntry(text);

    if (mounted) {
      setState(() {
        _isAnalyzing = false;
        _analysisResult = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Journal', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.menu_book, size: 64, color: Colors.purpleAccent),
            const SizedBox(height: 16),
            const Text(
              "Write your thoughts.",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              "Luna AI will detect your mood, track your symptoms, and organize your journal for you.",
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            
            Container(
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: TextField(
                controller: _controller,
                maxLines: 8,
                decoration: InputDecoration(
                  hintText: 'e.g. "I woke up feeling super exhausted and sad. My cramps are really bad today."',
                  hintStyle: TextStyle(color: Colors.grey.shade400),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.all(20),
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            if (_isAnalyzing)
              const Column(
                children: [
                  CircularProgressIndicator(color: Colors.purple),
                  SizedBox(height: 16),
                  Text("Luna is reading your journal...", style: TextStyle(color: Colors.purple, fontWeight: FontWeight.bold)),
                ],
              )
            else
              ElevatedButton.icon(
                onPressed: _analyzeJournal,
                icon: const Icon(Icons.auto_awesome),
                label: const Text('Analyze & Save'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
              ),
              
            if (_analysisResult != null) ...[
              const SizedBox(height: 32),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.purple.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.purple.withOpacity(0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.green),
                        SizedBox(width: 8),
                        Text("Successfully Logged!", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.purple)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildResultRow("Detected Mood", _analysisResult!['mood'], Icons.mood),
                    const SizedBox(height: 12),
                    _buildResultRow("Category", _analysisResult!['category'], Icons.category),
                    const SizedBox(height: 12),
                    
                    if ((_analysisResult!['symptoms'] as List).isNotEmpty) ...[
                      const Row(
                        children: [
                          Icon(Icons.sick, size: 16, color: Colors.grey),
                          SizedBox(width: 8),
                          Text("Symptoms Tracked:", style: TextStyle(color: Colors.grey, fontSize: 12)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: (_analysisResult!['symptoms'] as List).map((s) => Chip(
                          label: Text(s, style: const TextStyle(color: Colors.white, fontSize: 12)),
                          backgroundColor: Colors.purple,
                          padding: EdgeInsets.zero,
                        )).toList(),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildResultRow(String label, String value, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey),
        const SizedBox(width: 8),
        Text("$label: ", style: const TextStyle(color: Colors.grey, fontSize: 12)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}
