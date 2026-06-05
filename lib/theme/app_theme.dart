import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color primaryBg = Color(0xFF111214);
  static const Color cardBg = Color(0xFF1B1C20);
  static const Color accentRed = Color(0xFFE51221);
  static const Color peachText = Color(0xFFF0B398);
  static const Color textMuted = Color(0xFF9CA3AF);
  static const Color ratingGold = Color(0xFFFFC53D);

  static const Color watchingDot = Color(0xFFE51221);
  static const Color watchedBg = Color(0x1A81C784);
  static const Color watchedText = Color(0xFF81C784);
  static const Color unwatchedBg = Color(0x1A9CA3AF);
  static const Color unwatchedText = Color(0xFFD1D5DB);

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: primaryBg,
      cardColor: cardBg,
      primaryColor: accentRed,
      colorScheme: const ColorScheme.dark(
        primary: accentRed,
        secondary: peachText,
        surface: cardBg,
        onSurface: Colors.white,
      ),
      textTheme: GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme)
          .copyWith(
            titleLarge: GoogleFonts.outfit(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            titleMedium: GoogleFonts.outfit(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
            bodyLarge: GoogleFonts.inter(fontSize: 16, color: Colors.white),
            bodyMedium: GoogleFonts.inter(fontSize: 14, color: textMuted),
          ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: primaryBg,
        selectedItemColor: peachText,
        unselectedItemColor: textMuted,
        selectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
        unselectedLabelStyle: TextStyle(fontSize: 12),
      ),
    );
  }

  static String getCORSFriendlyUrl(String originalUrl) {
    if (originalUrl.startsWith('http')) {
      return 'https://images.weserv.nl/?url=${Uri.encodeComponent(originalUrl)}';
    }
    return originalUrl;
  }
}
