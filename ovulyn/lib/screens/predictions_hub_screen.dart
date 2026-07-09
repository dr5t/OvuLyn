import 'package:flutter/material.dart';

class PredictionData {
  final String title;
  final String level;
  final String description;
  final IconData icon;
  final Color color;
  final double severity; // 0.0 to 1.0

  PredictionData({
    required this.title,
    required this.level,
    required this.description,
    required this.icon,
    required this.color,
    required this.severity,
  });
}

class PredictionsHubScreen extends StatelessWidget {
  PredictionsHubScreen({super.key});

  final List<PredictionData> _predictions = [
    PredictionData(
      title: 'PMS Severity',
      level: 'Moderate',
      description: 'Based on your recent logs, there is an elevated probability of mild irritability and breast tenderness. Predictions may vary.',
      icon: Icons.mood_bad,
      color: Colors.orange,
      severity: 0.6,
    ),
    PredictionData(
      title: 'Ovulation Window',
      level: 'High Probability',
      description: 'Based on your historical cycle data, your predicted ovulation window is July 14–16. This is an estimate.',
      icon: Icons.water_drop,
      color: Colors.redAccent,
      severity: 0.85,
    ),
    PredictionData(
      title: 'Energy Levels',
      level: 'Low',
      description: 'Historically, your energy levels trend lower during this phase. Consider light activity.',
      icon: Icons.battery_charging_full,
      color: Colors.amber,
      severity: 0.3,
    ),
    PredictionData(
      title: 'Acne Flare-ups',
      level: 'Low Risk',
      description: 'Your logged hormonal patterns indicate a lower likelihood of acne flare-ups.',
      icon: Icons.face,
      color: Colors.green,
      severity: 0.2,
    ),
    PredictionData(
      title: 'Sleep Quality',
      level: 'Disturbed',
      description: 'Typical luteal phase data suggests potential sleep disturbances tonight. Practice sleep hygiene.',
      icon: Icons.bedtime,
      color: Colors.indigo,
      severity: 0.7,
    ),
    PredictionData(
      title: 'Bloating Risk',
      level: 'High',
      description: 'Based on your cycle phase, water retention probability is high. Stay hydrated.',
      icon: Icons.air,
      color: Colors.cyan,
      severity: 0.8,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Smart Predictions Hub', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(24.0),
              itemCount: _predictions.length,
              itemBuilder: (context, index) {
                final prediction = _predictions[index];
                return _buildPredictionCard(context, prediction);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'OvuLyn provides educational information and is not a substitute for professional medical advice, diagnosis, or treatment.',
              style: TextStyle(
                color: Colors.grey.shade500,
                fontSize: 10,
                height: 1.2,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPredictionCard(BuildContext context, PredictionData data) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: data.color.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: data.color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(data.icon, color: data.color, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.title,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      data.level,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: data.color,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            data.description,
            style: TextStyle(color: Colors.grey.shade700, height: 1.4, fontSize: 14),
          ),
          const SizedBox(height: 16),
          LinearProgressIndicator(
            value: data.severity,
            backgroundColor: data.color.withOpacity(0.1),
            valueColor: AlwaysStoppedAnimation<Color>(data.color),
            borderRadius: BorderRadius.circular(8),
            minHeight: 6,
          ),
        ],
      ),
    );
  }
}
