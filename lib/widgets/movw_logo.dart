import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MovWLogoText extends StatelessWidget {
  final double fontSize;

  const MovWLogoText({super.key, this.fontSize = 34});

  @override
  Widget build(BuildContext context) {
    final double letterSpacing = fontSize * 0.05;
    final double subtitleSize = fontSize * 0.35;

    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'Mov',
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: fontSize,
                  fontWeight: FontWeight.w900,
                  letterSpacing: letterSpacing,
                ),
              ),
              TextSpan(
                text: 'W',
                style: GoogleFonts.outfit(
                  color: const Color(0xFFC79038),
                  fontSize: fontSize,
                  fontWeight: FontWeight.w900,
                  letterSpacing: letterSpacing,
                ),
              ),
            ],
          ),
        ),
        Transform.translate(
          offset: const Offset(0, -4),
          child: Text(
            'YOUR FILM WATCHLIST',
            style: GoogleFonts.inter(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: subtitleSize,
              fontWeight: FontWeight.w500,
              letterSpacing: letterSpacing * 1.5,
            ),
          ),
        ),
      ],
    );
  }
}
