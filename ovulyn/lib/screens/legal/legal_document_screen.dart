import 'package:flutter/material.dart';
import '../../theme/ovulyn_theme.dart';

class LegalDocumentScreen extends StatelessWidget {
  final String title;
  final String version;
  final String lastUpdated;
  final String content;

  const LegalDocumentScreen({
    super.key,
    required this.title,
    required this.version,
    required this.lastUpdated,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<OvulynTheme>()!;

    return Scaffold(
      backgroundColor: theme.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BackButton(color: theme.textPrimary),
        title: Text(title, style: TextStyle(color: theme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(color: theme.textPrimary, fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: theme.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Version $version',
                      style: TextStyle(color: theme.primary, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Last Updated: $lastUpdated',
                    style: TextStyle(color: theme.textSecondary, fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Text(
                content,
                style: TextStyle(color: theme.textSecondary, fontSize: 15, height: 1.6),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
