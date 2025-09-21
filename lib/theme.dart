import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color background = Color(0xFFEFF2F5);
  static const Color deepForestGreen = Color(0xFF1B3A2A);
  static const Color aquaBlue = Color(0xFF509E86);
  static const Color marigoldOrange = Color(0xFFF79F1F);
  static const Color cream = Color(0xFFF5F5DC);
}

class AppThemes {
  static final ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.deepForestGreen,
      brightness: Brightness.light,
      primary: AppColors.deepForestGreen,
      secondary: AppColors.aquaBlue,
      tertiary: AppColors.marigoldOrange,
    ),
    textTheme: TextTheme(
      displayLarge: GoogleFonts.playfairDisplay(
        fontSize: 57, 
        fontWeight: FontWeight.bold, 
        color: AppColors.deepForestGreen
      ),
      titleLarge: GoogleFonts.playfairDisplay(
        fontSize: 36, 
        fontWeight: FontWeight.bold, 
        color: AppColors.deepForestGreen
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 16, 
        color: Colors.black87, 
        height: 1.5
      ),
      labelLarge: GoogleFonts.inter(
        fontSize: 16, 
        fontWeight: FontWeight.bold, 
        color: Colors.white
      ),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: const Color(0xFF121212),
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.deepForestGreen,
      brightness: Brightness.dark,
      primary: AppColors.aquaBlue,
      secondary: AppColors.aquaBlue,
      tertiary: AppColors.marigoldOrange,
    ),
    textTheme: TextTheme(
       displayLarge: GoogleFonts.playfairDisplay(
        fontSize: 57, 
        fontWeight: FontWeight.bold, 
        color: AppColors.cream
      ),
      titleLarge: GoogleFonts.playfairDisplay(
        fontSize: 36, 
        fontWeight: FontWeight.bold, 
        color: AppColors.cream
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 16, 
        color: Colors.white70, 
        height: 1.5
      ),
      labelLarge: GoogleFonts.inter(
        fontSize: 16, 
        fontWeight: FontWeight.bold, 
        color: Colors.white
      ),
    ),
  );
}

class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;

  void toggleTheme() {
    _themeMode =
        _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}
