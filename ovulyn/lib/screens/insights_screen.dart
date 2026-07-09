import 'package:flutter/material.dart';

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Insights')),
      body: const Center(
        child: Text('Analytics & Insights - Coming Soon', style: TextStyle(fontSize: 20, color: Colors.grey)),
      ),
    );
  }
}
