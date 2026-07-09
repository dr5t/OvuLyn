import 'package:flutter/material.dart';

class AiAssistantScreen extends StatelessWidget {
  const AiAssistantScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Luna AI')),
      body: const Center(
        child: Text('AI Assistant - Coming Soon', style: TextStyle(fontSize: 20, color: Colors.grey)),
      ),
    );
  }
}
