import 'package:flutter/material.dart';

/// A utility class that defines our custom design system and premium theme.
/// By centralizing our theme setup, we ensure consistent look and feel across the entire app.
class AppTheme {
  // Private constructor to prevent instantiation.
  AppTheme._();

  // Premium minimal colors requested by the design
  static const Color goldPrimary = Color(0xFFFBC02D);      // Gold / Yellow
  static const Color whiteSecondary = Color(0xFFFFFFFF);    // White
  static const Color backgroundLight = Color(0xFFF5F5F5);   // Light Grey
  static const Color textDark = Color(0xFF212121);          // Near Black for softer reading
  static const Color greyAccent = Color(0xFF757575);        // Dark Grey for secondary text/borders

  /// Defines the light theme configuration for Soni Jewellers.
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: backgroundLight,
      colorScheme: const ColorScheme.light(
        primary: goldPrimary,
        secondary: whiteSecondary,
        background: backgroundLight,
        surface: whiteSecondary,
        onPrimary: textDark,        // Dark text on gold primary background
        onSecondary: textDark,      // Dark text on white backgrounds
        onBackground: textDark,     // Dark text on page backgrounds
        onSurface: textDark,        // Dark text on card surfaces
      ),
      
      // AppBar Styling
      appBarTheme: const AppBarTheme(
        backgroundColor: whiteSecondary,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: textDark),
        titleTextStyle: TextStyle(
          color: textDark,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.2,
        ),
      ),

      // Primary Button (ElevatedButton) Styling
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: goldPrimary,
          foregroundColor: textDark,
          elevation: 0, // Flat design feels more premium and minimal
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8), // Clean slightly rounded corners
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
      ),

      // Text Link Buttons (e.g. Navigation prompts) Styling
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: textDark,
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // Text Input Fields Styling
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: whiteSecondary,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        
        // Idle state border (thin and light grey)
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
        ),
        
        // Active/Focused state border (gold and thicker)
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: goldPrimary, width: 2),
        ),
        
        // Error borders
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.redAccent, width: 2),
        ),
        
        labelStyle: const TextStyle(color: greyAccent, fontSize: 14),
        hintStyle: const TextStyle(color: Colors.black38, fontSize: 14),
      ),
    );
  }
}
