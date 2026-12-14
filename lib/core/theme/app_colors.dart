import 'package:flutter/material.dart';

abstract class AppColors {
  // Core Material ColorScheme properties
  Color get primary;
  Color get onPrimary;
  Color get secondary;
  Color get onSecondary;
  Color get error;
  Color get onError;
  Color get surface;
  Color get onSurface;
  Brightness get brightness;

  // Additional custom colors from the News app palette
  Color get disable;
  Color get secondaryText;
  Color get inputBackground;
  Color get stroke;
  Color get viewAllBackground;
  Color get overlay;

  // Helper method to easily generate a Flutter ColorScheme
  ColorScheme toColorScheme() {
    return ColorScheme(
      brightness: brightness,
      primary: primary,
      onPrimary: onPrimary,
      secondary: secondary,
      onSecondary: onSecondary,
      error: error,
      onError: onError,
      surface: surface,
      onSurface: onSurface,
      outline: stroke,
      surfaceContainerHighest: inputBackground,
      onSurfaceVariant: secondaryText,
      inverseSurface: primary,
      onInverseSurface: onPrimary,
      scrim: overlay,
    );
  }
}

class LightColors extends AppColors {
  @override
  Brightness get brightness => Brightness.light;

  @override
  Color get primary => const Color(0xFF171717); // Dark accent, category cards, bottom sheet

  @override
  Color get onPrimary => const Color(0xFFFFFFFF); // White text/icons on primary

  @override
  Color get secondary => const Color(0xFFA0A0A0); // Muted grey accent

  @override
  Color get onSecondary => const Color(0xFF171717); // Dark text/icons on grey accents

  @override
  Color get error => const Color(0xFFFF3232); // Red (not in design; preserved)

  @override
  Color get onError => const Color(0xFFFFFFFF);

  @override
  Color get surface => const Color(0xFFFFFFFF); // Pure white background

  @override
  Color get onSurface => const Color(0xFF171717); // Main dark text & icons

  // Extra Palette Colors
  @override
  Color get disable => const Color(0xFFB9B9B9); // Disabled elements

  @override
  Color get secondaryText => const Color(0xFFA0A0A0); // Author & timestamp text

  @override
  Color get inputBackground => const Color(0xFFFFFFFF); // Search input background

  @override
  Color get stroke => const Color(0xFF171717); // News card & input borders

  @override
  Color get viewAllBackground => const Color(0x80FFFFFF); // 50% white pill on dark cards (~#8D8D8D)

  @override
  Color get overlay => const Color(0x80000000); // Drawer & bottom sheet scrim
}

class DarkColors extends AppColors {
  @override
  Brightness get brightness => Brightness.dark;

  @override
  Color get primary => const Color(0xFFFFFFFF); // White accent, category cards, bottom sheet

  @override
  Color get onPrimary => const Color(0xFF171717); // Dark text/icons on primary

  @override
  Color get secondary => const Color(0xFFA0A0A0); // Muted grey accent

  @override
  Color get onSecondary => const Color(0xFFFFFFFF); // White text/icons on grey accents

  @override
  Color get error => const Color(0xFFFF3232); // Red (not in design; preserved)

  @override
  Color get onError => const Color(0xFFFFFFFF);

  @override
  Color get surface => const Color(0xFF171717); // Charcoal dark background

  @override
  Color get onSurface => const Color(0xFFFFFFFF); // Main white text & icons

  // Extra Palette Colors
  @override
  Color get disable => const Color(0xFF686868); // Disabled elements on dark surface

  @override
  Color get secondaryText => const Color(0xFFA0A0A0); // Author & timestamp text

  @override
  Color get inputBackground => const Color(0xFF171717); // Search & drawer dropdown fill

  @override
  Color get stroke => const Color(0xFFFFFFFF); // News card, input & drawer borders

  @override
  Color get viewAllBackground => const Color(0x80000000); // 50% black pill on white cards (~#808080)

  @override
  Color get overlay => const Color(0x80000000); // Drawer & bottom sheet scrim
}