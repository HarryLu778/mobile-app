import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppThemeData {
  static const _lightFillColor = Colors.white;
  static const _darkFillColor = Colors.black;

  static final Color _lightFocusColor = Colors.white;
  static final Color _darkFocusColor = Colors.black.withOpacity(0.12);

  static ThemeData lightThemeData =
      themeData(lightColorScheme, _lightFocusColor);
  static ThemeData darkThemeData = themeData(darkColorScheme, _darkFocusColor);

  static ThemeData themeData(ColorScheme colorScheme, Color focusColor) {
    return ThemeData(
      colorScheme: colorScheme,
      textTheme: _textTheme,
      primaryColor: Colors.white,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        elevation: 0,
        iconTheme: IconThemeData(color: colorScheme.primary),
      ),
      iconTheme: IconThemeData(color: colorScheme.onPrimary),
      canvasColor: colorScheme.surface,
      scaffoldBackgroundColor: colorScheme.surface,
      highlightColor: Colors.transparent,
      focusColor: focusColor,
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: Color.alphaBlend(
          _lightFillColor.withOpacity(0.80),
          _darkFillColor,
        ),
        contentTextStyle: _textTheme.titleMedium!.apply(color: _darkFillColor),
      ),
    );
  }

  static const ColorScheme lightColorScheme = ColorScheme(
    primary: _darkFillColor,
    primaryContainer: Color(0xFF9e1718),
    secondary: Colors.white,
    secondaryContainer: Colors.white,
    surface: Colors.white,
    error: _darkFillColor,
    onError: _darkFillColor,
    onPrimary: _darkFillColor,
    onSecondary: Color(0xFF322942),
    onSurface: Color(0xFF241E30),
    brightness: Brightness.light,
  );

  static const ColorScheme darkColorScheme = ColorScheme(
    primary: Color.fromRGBO(232, 180, 71, 1),
    primaryContainer: Color(0xFF1CDEC9),
    secondary: Color(0xFF4D1F7C),
    secondaryContainer: Color(0xFF451B6F),
    surface: Color(0xFF1F1929),
    // White with 0.05 opacity
    error: _darkFillColor,
    onError: _darkFillColor,
    onPrimary: _darkFillColor,
    onSecondary: _darkFillColor,
    onSurface: _darkFillColor,
    brightness: Brightness.dark,
  );

  static const _regular = FontWeight.w400;
  static const _medium = FontWeight.w500;
  static const _semiBold = FontWeight.w600;
  static const _bold = FontWeight.w700;

  static final TextTheme _textTheme = TextTheme(
    //title
    titleLarge: GoogleFonts.notoSans(fontWeight: _bold, fontSize: 22.0, color: Colors.black),
    titleMedium: GoogleFonts.notoSans(fontWeight: _medium, fontSize: 16.0, color: Colors.black),
    titleSmall: GoogleFonts.notoSans(fontWeight: _regular, fontSize: 14.0, color: Colors.black),
    //label
    labelLarge: GoogleFonts.notoSans(fontWeight: _bold, fontSize: 14.0, color: Colors.black),
    labelMedium: GoogleFonts.notoSans(fontWeight: _regular, fontSize: 14.0, color: Colors.black),
    labelSmall: GoogleFonts.notoSans(fontWeight: _regular, fontSize: 12.0, color: Colors.black),
    //body
    bodySmall: GoogleFonts.notoSans(
        fontWeight: _regular, fontSize: 16.0, color: Colors.black),
    bodyLarge: GoogleFonts.notoSans(fontWeight: _semiBold, fontSize: 14.0, color: Colors.black),
    bodyMedium: GoogleFonts.notoSans(
        fontWeight: _medium, fontSize: 16.0, color: Colors.black),
  );
}
