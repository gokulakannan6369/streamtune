import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// A class that contains all theme configurations for the music streaming application.
class AppTheme {
  AppTheme._();

  // Adaptive Audio Spectrum Color System
  static const Color primaryLight = Color(0xFF1DB954); // Spotify-inspired green
  static const Color primaryDark =
      Color(0xFF1DB954); // Same green for consistency
  static const Color secondaryLight = Color(0xFF191414); // Deep charcoal
  static const Color secondaryDark = Color(0xFF191414); // Deep charcoal
  static const Color accentLight = Color(0xFFFF6B35); // Warm orange
  static const Color accentDark = Color(0xFFFF6B35); // Warm orange

  // Background colors optimized for extended listening sessions
  static const Color backgroundLight = Color(0xFFFFFFFF);
  static const Color backgroundDark =
      Color(0xFF191414); // Deep charcoal background
  static const Color surfaceLight = Color(0xFFF8F8F8);
  static const Color surfaceDark =
      Color(0xFF121212); // True dark surface for OLED
  static const Color surfaceVariantLight = Color(0xFFF0F0F0);
  static const Color surfaceVariantDark = Color(0xFF2A2A2A); // Elevated surface

  // Text colors with proper contrast for mobile screens
  static const Color onPrimaryLight = Color(0xFFFFFFFF);
  static const Color onPrimaryDark = Color(0xFF000000);
  static const Color onSecondaryLight = Color(0xFFFFFFFF);
  static const Color onSecondaryDark = Color(0xFFFFFFFF);
  static const Color onBackgroundLight = Color(0xFF000000);
  static const Color onBackgroundDark =
      Color(0xFFFFFFFF); // Pure white for maximum contrast
  static const Color onSurfaceLight = Color(0xFF000000);
  static const Color onSurfaceDark =
      Color(0xFFFFFFFF); // Pure white for readability

  // Status colors harmonizing with the audio theme
  static const Color errorLight = Color(0xFFCF6679); // Soft red
  static const Color errorDark = Color(0xFFCF6679);
  static const Color successLight =
      Color(0xFF4CAF50); // Harmonizes with primary green
  static const Color successDark = Color(0xFF4CAF50);
  static const Color warningLight =
      Color(0xFFFFC107); // Network issues and premium prompts
  static const Color warningDark = Color(0xFFFFC107);

  // Outline and divider colors for minimal borders
  static const Color outlineLight = Color(0x1A000000); // 0.1 opacity
  static const Color outlineDark = Color(0xFF404040); // Minimal border color
  static const Color dividerLight = Color(0x1A000000);
  static const Color dividerDark = Color(0x1AFFFFFF);

  // Shadow colors for subtle elevation
  static const Color shadowLight =
      Color(0x1A000000); // 2-4dp shadows with 0.1 opacity
  static const Color shadowDark = Color(0x1A000000);

  /// Light theme optimized for daytime listening
  static ThemeData lightTheme = ThemeData(
      brightness: Brightness.light,
      colorScheme: ColorScheme(
          brightness: Brightness.light,
          primary: primaryLight,
          onPrimary: onPrimaryLight,
          primaryContainer: primaryLight.withValues(alpha: 0.1),
          onPrimaryContainer: primaryLight,
          secondary: accentLight,
          onSecondary: onPrimaryLight,
          secondaryContainer: accentLight.withValues(alpha: 0.1),
          onSecondaryContainer: accentLight,
          tertiary: successLight,
          onTertiary: onPrimaryLight,
          tertiaryContainer: successLight.withValues(alpha: 0.1),
          onTertiaryContainer: successLight,
          error: errorLight,
          onError: onPrimaryLight,
          surface: surfaceLight,
          onSurface: onSurfaceLight,
          onSurfaceVariant: onSurfaceLight.withValues(alpha: 0.6),
          outline: outlineLight,
          outlineVariant: outlineLight.withValues(alpha: 0.5),
          shadow: shadowLight,
          scrim: shadowLight,
          inverseSurface: surfaceDark,
          onInverseSurface: onSurfaceDark,
          inversePrimary: primaryDark),
      scaffoldBackgroundColor: backgroundLight,
      cardColor: surfaceLight,
      dividerColor: dividerLight,

      // AppBar theme for clean, uncluttered interfaces
      appBarTheme: AppBarTheme(
          backgroundColor: backgroundLight,
          foregroundColor: onBackgroundLight,
          elevation: 0, // Flat design for sonic minimalism
          centerTitle: false,
          titleTextStyle: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: onBackgroundLight),
          iconTheme: IconThemeData(color: onBackgroundLight),
          actionsIconTheme: IconThemeData(color: onBackgroundLight)),

      // Card theme with subtle elevation
      cardTheme: CardTheme(
          color: surfaceLight,
          elevation: 2.0,
          shadowColor: shadowLight,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8)),

      // Bottom navigation optimized for one-handed operation
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: surfaceLight,
          selectedItemColor: primaryLight,
          unselectedItemColor: onSurfaceLight.withValues(alpha: 0.6),
          type: BottomNavigationBarType.fixed,
          elevation: 8.0,
          selectedLabelStyle:
              GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500),
          unselectedLabelStyle:
              GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w400)),

      // Floating action button for primary audio actions
      floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: primaryLight,
          foregroundColor: onPrimaryLight,
          elevation: 4.0,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.0))),

      // Button themes following sonic minimalism
      elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
              foregroundColor: onPrimaryLight,
              backgroundColor: primaryLight,
              elevation: 2.0,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24.0)),
              textStyle: GoogleFonts.inter(
                  fontSize: 14, fontWeight: FontWeight.w500))),
      outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
              foregroundColor: primaryLight,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              side: BorderSide(color: primaryLight, width: 1.5),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24.0)),
              textStyle: GoogleFonts.inter(
                  fontSize: 14, fontWeight: FontWeight.w500))),
      textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
              foregroundColor: primaryLight,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0)),
              textStyle: GoogleFonts.inter(
                  fontSize: 14, fontWeight: FontWeight.w500))),

      // Typography using Inter font family
      textTheme: _buildTextTheme(isLight: true),

      // Input decoration for search and form fields
      inputDecorationTheme: InputDecorationTheme(
          fillColor: surfaceVariantLight,
          filled: true,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide.none),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide.none),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide(color: primaryLight, width: 2.0)),
          errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0), borderSide: BorderSide(color: errorLight, width: 1.0)),
          focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0), borderSide: BorderSide(color: errorLight, width: 2.0)),
          labelStyle: GoogleFonts.inter(color: onSurfaceLight.withValues(alpha: 0.6), fontSize: 14, fontWeight: FontWeight.w400),
          hintStyle: GoogleFonts.inter(color: onSurfaceLight.withValues(alpha: 0.4), fontSize: 14, fontWeight: FontWeight.w400),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16)),

      // Switch theme for settings
      switchTheme: SwitchThemeData(thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryLight;
        }
        return onSurfaceLight.withValues(alpha: 0.3);
      }), trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryLight.withValues(alpha: 0.3);
        }
        return onSurfaceLight.withValues(alpha: 0.1);
      })),

      // Checkbox theme
      checkboxTheme: CheckboxThemeData(
          fillColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return primaryLight;
            }
            return Colors.transparent;
          }),
          checkColor: WidgetStateProperty.all(onPrimaryLight),
          side: BorderSide(color: outlineLight, width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.0))),

      // Radio theme
      radioTheme: RadioThemeData(fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryLight;
        }
        return onSurfaceLight.withValues(alpha: 0.6);
      })),

      // Progress indicator for loading states
      progressIndicatorTheme: ProgressIndicatorThemeData(color: primaryLight, linearTrackColor: primaryLight.withValues(alpha: 0.2), circularTrackColor: primaryLight.withValues(alpha: 0.2)),

      // Slider theme for audio controls
      sliderTheme: SliderThemeData(activeTrackColor: primaryLight, thumbColor: primaryLight, overlayColor: primaryLight.withValues(alpha: 0.2), inactiveTrackColor: onSurfaceLight.withValues(alpha: 0.2), trackHeight: 4.0, thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8.0)),

      // Tab bar theme
      tabBarTheme: TabBarTheme(labelColor: primaryLight, unselectedLabelColor: onSurfaceLight.withValues(alpha: 0.6), indicatorColor: primaryLight, indicatorSize: TabBarIndicatorSize.label, labelStyle: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600), unselectedLabelStyle: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w400)),

      // Tooltip theme
      tooltipTheme: TooltipThemeData(decoration: BoxDecoration(color: onSurfaceLight.withValues(alpha: 0.9), borderRadius: BorderRadius.circular(8.0)), textStyle: GoogleFonts.inter(color: surfaceLight, fontSize: 12, fontWeight: FontWeight.w400), padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8)),

      // Snackbar theme
      snackBarTheme: SnackBarThemeData(backgroundColor: onSurfaceLight.withValues(alpha: 0.9), contentTextStyle: GoogleFonts.inter(color: surfaceLight, fontSize: 14, fontWeight: FontWeight.w400), actionTextColor: primaryLight, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0))), dialogTheme: DialogThemeData(backgroundColor: surfaceLight));

  /// Dark theme optimized for extended listening sessions and OLED displays
  static ThemeData darkTheme = ThemeData(
      brightness: Brightness.dark,
      colorScheme: ColorScheme(
          brightness: Brightness.dark,
          primary: primaryDark,
          onPrimary: onPrimaryDark,
          primaryContainer: primaryDark.withValues(alpha: 0.2),
          onPrimaryContainer: primaryDark,
          secondary: accentDark,
          onSecondary: onPrimaryLight,
          secondaryContainer: accentDark.withValues(alpha: 0.2),
          onSecondaryContainer: accentDark,
          tertiary: successDark,
          onTertiary: onPrimaryLight,
          tertiaryContainer: successDark.withValues(alpha: 0.2),
          onTertiaryContainer: successDark,
          error: errorDark,
          onError: onPrimaryLight,
          surface: surfaceDark,
          onSurface: onSurfaceDark,
          onSurfaceVariant: onSurfaceDark.withValues(alpha: 0.6),
          outline: outlineDark,
          outlineVariant: outlineDark.withValues(alpha: 0.5),
          shadow: shadowDark,
          scrim: shadowDark,
          inverseSurface: surfaceLight,
          onInverseSurface: onSurfaceLight,
          inversePrimary: primaryLight),
      scaffoldBackgroundColor: backgroundDark,
      cardColor: surfaceDark,
      dividerColor: dividerDark,

      // AppBar theme for dark mode
      appBarTheme: AppBarTheme(
          backgroundColor: backgroundDark,
          foregroundColor: onBackgroundDark,
          elevation: 0,
          centerTitle: false,
          titleTextStyle: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: onBackgroundDark),
          iconTheme: IconThemeData(color: onBackgroundDark),
          actionsIconTheme: IconThemeData(color: onBackgroundDark)),

      // Card theme with subtle elevation for dark mode
      cardTheme: CardTheme(
          color: surfaceDark,
          elevation: 2.0,
          shadowColor: shadowDark,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8)),

      // Bottom navigation for dark mode
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: surfaceDark,
          selectedItemColor: primaryDark,
          unselectedItemColor: onSurfaceDark.withValues(alpha: 0.6),
          type: BottomNavigationBarType.fixed,
          elevation: 8.0,
          selectedLabelStyle:
              GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500),
          unselectedLabelStyle:
              GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w400)),

      // Floating action button for dark mode
      floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: primaryDark,
          foregroundColor: onPrimaryDark,
          elevation: 4.0,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.0))),

      // Button themes for dark mode
      elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
              foregroundColor: onPrimaryDark,
              backgroundColor: primaryDark,
              elevation: 2.0,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24.0)),
              textStyle: GoogleFonts.inter(
                  fontSize: 14, fontWeight: FontWeight.w500))),
      outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
              foregroundColor: primaryDark,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              side: BorderSide(color: primaryDark, width: 1.5),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24.0)),
              textStyle: GoogleFonts.inter(
                  fontSize: 14, fontWeight: FontWeight.w500))),
      textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
              foregroundColor: primaryDark,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0)),
              textStyle: GoogleFonts.inter(
                  fontSize: 14, fontWeight: FontWeight.w500))),

      // Typography for dark mode
      textTheme: _buildTextTheme(isLight: false),

      // Input decoration for dark mode
      inputDecorationTheme: InputDecorationTheme(
          fillColor: surfaceVariantDark,
          filled: true,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide.none),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide.none),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
              borderSide: BorderSide(color: primaryDark, width: 2.0)),
          errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0), borderSide: BorderSide(color: errorDark, width: 1.0)),
          focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0), borderSide: BorderSide(color: errorDark, width: 2.0)),
          labelStyle: GoogleFonts.inter(color: onSurfaceDark.withValues(alpha: 0.6), fontSize: 14, fontWeight: FontWeight.w400),
          hintStyle: GoogleFonts.inter(color: onSurfaceDark.withValues(alpha: 0.4), fontSize: 14, fontWeight: FontWeight.w400),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16)),

      // Switch theme for dark mode
      switchTheme: SwitchThemeData(thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryDark;
        }
        return onSurfaceDark.withValues(alpha: 0.3);
      }), trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryDark.withValues(alpha: 0.3);
        }
        return onSurfaceDark.withValues(alpha: 0.1);
      })),

      // Checkbox theme for dark mode
      checkboxTheme: CheckboxThemeData(
          fillColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return primaryDark;
            }
            return Colors.transparent;
          }),
          checkColor: WidgetStateProperty.all(onPrimaryDark),
          side: BorderSide(color: outlineDark, width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.0))),

      // Radio theme for dark mode
      radioTheme: RadioThemeData(fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryDark;
        }
        return onSurfaceDark.withValues(alpha: 0.6);
      })),

      // Progress indicator for dark mode
      progressIndicatorTheme: ProgressIndicatorThemeData(color: primaryDark, linearTrackColor: primaryDark.withValues(alpha: 0.2), circularTrackColor: primaryDark.withValues(alpha: 0.2)),

      // Slider theme for dark mode
      sliderTheme: SliderThemeData(activeTrackColor: primaryDark, thumbColor: primaryDark, overlayColor: primaryDark.withValues(alpha: 0.2), inactiveTrackColor: onSurfaceDark.withValues(alpha: 0.2), trackHeight: 4.0, thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8.0)),

      // Tab bar theme for dark mode
      tabBarTheme: TabBarTheme(labelColor: primaryDark, unselectedLabelColor: onSurfaceDark.withValues(alpha: 0.6), indicatorColor: primaryDark, indicatorSize: TabBarIndicatorSize.label, labelStyle: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600), unselectedLabelStyle: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w400)),

      // Tooltip theme for dark mode
      tooltipTheme: TooltipThemeData(decoration: BoxDecoration(color: onSurfaceDark.withValues(alpha: 0.9), borderRadius: BorderRadius.circular(8.0)), textStyle: GoogleFonts.inter(color: surfaceDark, fontSize: 12, fontWeight: FontWeight.w400), padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8)),

      // Snackbar theme for dark mode
      snackBarTheme: SnackBarThemeData(backgroundColor: onSurfaceDark.withValues(alpha: 0.9), contentTextStyle: GoogleFonts.inter(color: surfaceDark, fontSize: 14, fontWeight: FontWeight.w400), actionTextColor: primaryDark, behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0))), dialogTheme: DialogThemeData(backgroundColor: surfaceVariantDark));

  /// Helper method to build text theme using Inter font family
  static TextTheme _buildTextTheme({required bool isLight}) {
    final Color textHighEmphasis =
        isLight ? onBackgroundLight : onBackgroundDark;
    final Color textMediumEmphasis = isLight
        ? onBackgroundLight.withValues(alpha: 0.6)
        : onBackgroundDark.withValues(alpha: 0.6);
    final Color textDisabled = isLight
        ? onBackgroundLight.withValues(alpha: 0.38)
        : onBackgroundDark.withValues(alpha: 0.38);

    return TextTheme(
        // Display styles for large headings
        displayLarge: GoogleFonts.inter(
            fontSize: 57,
            fontWeight: FontWeight.w400,
            color: textHighEmphasis,
            letterSpacing: -0.25),
        displayMedium: GoogleFonts.inter(
            fontSize: 45, fontWeight: FontWeight.w400, color: textHighEmphasis),
        displaySmall: GoogleFonts.inter(
            fontSize: 36, fontWeight: FontWeight.w400, color: textHighEmphasis),

        // Headline styles for section headers
        headlineLarge: GoogleFonts.inter(
            fontSize: 32, fontWeight: FontWeight.w600, color: textHighEmphasis),
        headlineMedium: GoogleFonts.inter(
            fontSize: 28, fontWeight: FontWeight.w600, color: textHighEmphasis),
        headlineSmall: GoogleFonts.inter(
            fontSize: 24, fontWeight: FontWeight.w600, color: textHighEmphasis),

        // Title styles for cards and lists
        titleLarge: GoogleFonts.inter(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: textHighEmphasis,
            letterSpacing: 0),
        titleMedium: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: textHighEmphasis,
            letterSpacing: 0.15),
        titleSmall: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: textHighEmphasis,
            letterSpacing: 0.1),

        // Body styles for main content
        bodyLarge: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: textHighEmphasis,
            letterSpacing: 0.5),
        bodyMedium: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: textHighEmphasis,
            letterSpacing: 0.25),
        bodySmall: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: textMediumEmphasis,
            letterSpacing: 0.4),

        // Label styles for buttons and captions
        labelLarge: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: textHighEmphasis,
            letterSpacing: 0.1),
        labelMedium: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: textMediumEmphasis,
            letterSpacing: 0.5),
        labelSmall: GoogleFonts.inter(
            fontSize: 11,
            fontWeight: FontWeight.w400,
            color: textDisabled,
            letterSpacing: 0.5));
  }
}
