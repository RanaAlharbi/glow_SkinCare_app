import 'package:flutter/material.dart';
import 'package:glow_app/app_colors.dart';

import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static final ThemeData theme = ThemeData(
    // Text theme
    textTheme: TextTheme(
      titleLarge: GoogleFonts.poppins(
        fontSize: 30,
        fontWeight: FontWeight.bold,
        color: AppColors.lightCream,
      ),
      bodySmall: GoogleFonts.poppins(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: AppColors.softSage,
      ),
      titleMedium: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColors.softSage,
      ),
      titleSmall: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.bold,
        color: AppColors.primary,
      ),
    ),

  
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: AppColors.softSage),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.lightCream,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12), // rounded corners
        borderSide: const BorderSide(color: AppColors.lightCream, width: 1.5),
      ),
      labelStyle: GoogleFonts.poppins(color: AppColors.lightCream),
      prefixIconColor: AppColors.lightCream,
      suffixIconColor: AppColors.lightCream,
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.lightCream, width: 2),
      ),
    ),
    
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: AppColors.warmBrown,
      selectionColor: AppColors.softSage,
    ),

    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.lightCream,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.warmBrown,
    ),
  );
}
