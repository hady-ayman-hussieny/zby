import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const navy = Color(0xFF1A2744);
  static const navy2 = Color(0xFF243258);
  static const orange = Color(0xFFF5A623);
  static const orangeDark = Color(0xFFE0901A);
  static const teal = Color(0xFF4ECDC4);
  static const sky = Color(0xFF74B9E7);
  static const green = Color(0xFF22C55E);
  static const pink = Color(0xFFF472B6);
  static const purple = Color(0xFFA78BFA);
  static const red = Color(0xFFEF4444);
  static const bg = Color(0xFFF4F7FB);
  static const white = Color(0xFFFFFFFF);
  static const t1 = Color(0xFF1A2744);
  static const t2 = Color(0xFF4A5568);
  static const t3 = Color(0xFF8A98B0);
  static const cardBg = Color(0xFFFFFFFF);
  static const divider = Color(0xFFEDF0F5);
}

class AppTheme {
  static ThemeData get theme => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.orange,
          primary: AppColors.orange,
          secondary: AppColors.teal,
          surface: AppColors.bg,
        ),
        scaffoldBackgroundColor: AppColors.bg,
        textTheme: GoogleFonts.nunitoTextTheme().copyWith(
          displayLarge: GoogleFonts.nunito(fontSize: 32, color: AppColors.navy),
          displayMedium:
              GoogleFonts.nunito(fontSize: 26, color: AppColors.navy),
          displaySmall: GoogleFonts.nunito(fontSize: 22, color: AppColors.navy),
          headlineMedium:
              GoogleFonts.nunito(fontSize: 18, color: AppColors.navy),
          bodyLarge: GoogleFonts.nunito(fontSize: 15, color: AppColors.t1),
          bodyMedium: GoogleFonts.nunito(fontSize: 13, color: AppColors.t2),
          labelLarge:
              GoogleFonts.nunito(fontSize: 14, fontWeight: FontWeight.w800),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.orange,
            foregroundColor: Colors.white,
            elevation: 0,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
            textStyle:
                GoogleFonts.nunito(fontSize: 16, fontWeight: FontWeight.w900),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppColors.divider, width: 2),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppColors.divider, width: 2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: AppColors.orange, width: 2),
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      );
}
