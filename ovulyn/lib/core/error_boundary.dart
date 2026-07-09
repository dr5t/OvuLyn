import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../screens/error/global_error_screen.dart';

class ErrorBoundary {
  static void initialize() {
    // Catch Flutter framework errors (e.g., Widget build errors)
    FlutterError.onError = (FlutterErrorDetails details) {
      if (kReleaseMode) {
        // In production, log to a remote service like Sentry or Crashlytics
        // Sentry.captureException(details.exception, stackTrace: details.stack);
        debugPrint('Production Error Logged: ${details.exception}');
      } else {
        // In debug, print to console as usual
        FlutterError.dumpErrorToConsole(details);
      }
    };

    // Override the default "Red Screen of Death"
    ErrorWidget.builder = (FlutterErrorDetails details) {
      // Return our branded fallback UI instead of the red screen
      return GlobalErrorScreen(
        exception: details.exception,
      );
    };

    // Catch asynchronous errors that aren't caught by the Flutter framework
    PlatformDispatcher.instance.onError = (error, stack) {
      if (kReleaseMode) {
        // Sentry.captureException(error, stackTrace: stack);
        debugPrint('Async Production Error Logged: $error');
      } else {
        debugPrint('Async Error: $error\n$stack');
      }
      return true; // Prevents the app from crashing
    };
  }
}
