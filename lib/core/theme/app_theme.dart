import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const primary = Color(0xFF6B4EFF);
  static const primaryLight = Color(0xFFEEEBFF);
  static const background = Color(0xFFFFFFFF);
  static const textDark = Color(0xFF1A1A2E);
  static const textGrey = Color(0xFF8E8E93);
  static const textLight = Color(0xFFB0B0C0);
  static const success = Color(0xFF34C759);
  static const border = Color(0xFFE5E5EA);
  static const gradientStart = Color(0xFFFF6B6B);
  static const gradientEnd = Color(0xFF6B4EFF);
  static const cardBg = Color(0xFFF8F8FF);

  // Profile & Premium screens (warm neutral palette from Figma)
  static const profileCardBg = Color(0xFFF6F3F2);
  static const profileMutedText = Color(0xFF5A413A);
  static const whatsappGreen = Color(0xFF2A674C);
  static const logoutBg = Color(0xFFFFDAD6);
  static const logoutText = Color(0xFFBA1A1A);
  static const badgeBg = Color(0xFFE4DFFF);
  static const badgeText = Color(0xFF3C22C7);
  static const premiumAccent = Color(0xFFEF5931);
  static const premiumHeadline = Color(0xFFFFE019);
}

class AppTheme {
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: AppColors.background,
        textTheme: GoogleFonts.interTextTheme(),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.background,
          elevation: 0,
          centerTitle: false,
          iconTheme: IconThemeData(color: AppColors.textDark),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 56),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(50),
            ),
            textStyle: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      );
}
