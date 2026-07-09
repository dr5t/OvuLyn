import 'package:flutter/material.dart';
import '../../theme/ovulyn_theme.dart';

class GlobalErrorScreen extends StatelessWidget {
  final Object exception;
  final VoidCallback? onRetry;

  const GlobalErrorScreen({super.key, required this.exception, this.onRetry});

  @override
  Widget build(BuildContext context) {
    // Attempt to get the theme safely; if it fails (e.g., context isn't fully ready), use fallback colors.
    final theme = Theme.of(context).extension<OvulynTheme>();
    final bgColor = theme?.background ?? const Color(0xFF1A1A24);
    final primaryColor = theme?.primary ?? const Color(0xFF9D86E9);
    final textColor = theme?.textPrimary ?? Colors.white;

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(Icons.wifi_tethering_error_rounded, size: 80, color: primaryColor.withOpacity(0.8)),
              const SizedBox(height: 24),
              Text(
                'Cosmic Interruption',
                style: TextStyle(
                  color: textColor,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                'Something went wrong on our end. Your data is safe, but we encountered an unexpected error.',
                style: TextStyle(
                  color: textColor.withOpacity(0.7),
                  fontSize: 16,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              // We hide the actual exception from users in production, but we can log it internally.
              ElevatedButton(
                onPressed: () {
                  if (onRetry != null) {
                    onRetry!();
                  } else {
                    // Default fallback: Go to splash or home
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text('Return to Safety', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
