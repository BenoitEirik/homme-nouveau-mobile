import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Couleurs de la charte L'Homme Nouveau.
abstract final class AppColors {
  static const Color primary = Color(0xFFE30613);
  static const Color primaryDark = Color(0xFFB8050F);
  static const Color background = Color(0xFFFFFFFF);
  static const Color surface = Color(0xFFF9FAFB);
  static const Color text = Color(0xFF111827);
  static const Color textMuted = Color(0xFF6B7280);
  static const Color border = Color(0xFFE5E7EB);
}

final appLightTheme = ShadThemeData(
  brightness: Brightness.light,
  radius: BorderRadius.zero,
  colorScheme: const ShadRedColorScheme.light(
    background: AppColors.background,
    foreground: AppColors.text,
    muted: AppColors.surface,
    mutedForeground: AppColors.textMuted,
    border: AppColors.border,
    primary: AppColors.primary,
    primaryForeground: Colors.white,
  ),
);

final appDarkTheme = ShadThemeData(
  brightness: Brightness.dark,
  radius: BorderRadius.zero,
  colorScheme: const ShadRedColorScheme.dark(),
);
