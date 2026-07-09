import 'package:flutter/material.dart';

class OvulynTheme extends ThemeExtension<OvulynTheme> {
  final Color background;
  final Color surface;
  final Color surfaceElevated;
  final Color primary;
  final Color secondary;
  final Color textPrimary;
  final Color textSecondary;
  final Color glow;
  final Color border;
  
  // Chat Bubble specifics
  final Color userBubble;
  final Color aiBubble;
  final Color typingIndicator;

  const OvulynTheme({
    required this.background,
    required this.surface,
    required this.surfaceElevated,
    required this.primary,
    required this.secondary,
    required this.textPrimary,
    required this.textSecondary,
    required this.glow,
    required this.border,
    required this.userBubble,
    required this.aiBubble,
    required this.typingIndicator,
  });

  @override
  ThemeExtension<OvulynTheme> copyWith({
    Color? background,
    Color? surface,
    Color? surfaceElevated,
    Color? primary,
    Color? secondary,
    Color? textPrimary,
    Color? textSecondary,
    Color? glow,
    Color? border,
    Color? userBubble,
    Color? aiBubble,
    Color? typingIndicator,
  }) {
    return OvulynTheme(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      primary: primary ?? this.primary,
      secondary: secondary ?? this.secondary,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      glow: glow ?? this.glow,
      border: border ?? this.border,
      userBubble: userBubble ?? this.userBubble,
      aiBubble: aiBubble ?? this.aiBubble,
      typingIndicator: typingIndicator ?? this.typingIndicator,
    );
  }

  @override
  ThemeExtension<OvulynTheme> lerp(ThemeExtension<OvulynTheme>? other, double t) {
    if (other is! OvulynTheme) {
      return this;
    }
    return OvulynTheme(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceElevated: Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      glow: Color.lerp(glow, other.glow, t)!,
      border: Color.lerp(border, other.border, t)!,
      userBubble: Color.lerp(userBubble, other.userBubble, t)!,
      aiBubble: Color.lerp(aiBubble, other.aiBubble, t)!,
      typingIndicator: Color.lerp(typingIndicator, other.typingIndicator, t)!,
    );
  }
}
