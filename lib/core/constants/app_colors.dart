import 'package:flutter/material.dart';

/// Design system color palette for the Tulu Lipi app.
/// Inspired by the rich earth tones of Tulunadu coastal landscapes
/// combined with vibrant, kid-friendly accent colors.
class AppColors {
  AppColors._();

  // ── Primary brand palette ──
  static const Color primary = Color(0xFF6C3CE1);       // Deep violet
  static const Color primaryLight = Color(0xFF9B7AF2);   // Light violet
  static const Color primaryDark = Color(0xFF4A1DB8);    // Dark violet

  // ── Secondary accent palette ──
  static const Color accent = Color(0xFFFF6B35);         // Warm orange
  static const Color accentLight = Color(0xFFFF9A6C);    // Peach
  static const Color accentDark = Color(0xFFD44D1A);     // Deep orange

  // ── Surface & background ──
  static const Color background = Color(0xFF0D1117);     // Deep dark
  static const Color surface = Color(0xFF161B22);        // Card dark
  static const Color surfaceLight = Color(0xFF21262D);   // Elevated dark
  static const Color surfaceBright = Color(0xFF2D333B);  // Bright card

  // ── Text ──
  static const Color textPrimary = Color(0xFFF0F6FC);
  static const Color textSecondary = Color(0xFF8B949E);
  static const Color textMuted = Color(0xFF6E7681);

  // ── Semantic ──
  static const Color success = Color(0xFF3FB950);
  static const Color warning = Color(0xFFD29922);
  static const Color error = Color(0xFFF85149);
  static const Color info = Color(0xFF58A6FF);

  // ── Canvas / tracing colors ──
  static const Color canvasBackground = Color(0xFF1A1F2B);
  static const Color canvasGrid = Color(0xFF2A3040);
  static const Color ghostGlyph = Color(0x336C3CE1);     // Faint purple guide
  static const Color strokeActive = Color(0xFFFF6B35);    // Active stroke

  // ── Brush palette for tracing ──
  static const List<Color> brushColors = [
    Color(0xFFFF6B35),  // Orange
    Color(0xFF3FB950),  // Green
    Color(0xFF58A6FF),  // Blue
    Color(0xFFE040FB),  // Magenta
    Color(0xFFFFD600),  // Yellow
    Color(0xFF00E5FF),  // Cyan
    Color(0xFFFF4081),  // Pink
    Color(0xFFB388FF),  // Lavender
  ];

  // ── Star rating colors ──
  static const Color starFilled = Color(0xFFFFD600);
  static const Color starEmpty = Color(0xFF3D4250);

  // ── Category card gradients ──
  static const List<List<Color>> categoryGradients = [
    [Color(0xFF6C3CE1), Color(0xFF9B7AF2)],  // Vowels - Purple
    [Color(0xFFFF6B35), Color(0xFFFF9A6C)],  // Consonants - Orange
    [Color(0xFF3FB950), Color(0xFF7EE08A)],  // Gunithakshara - Green
    [Color(0xFF58A6FF), Color(0xFF9ECBFF)],  // Conjuncts - Blue
    [Color(0xFFE040FB), Color(0xFFF48CFF)],  // Numerals - Magenta
  ];

  // ── Level badge colors ──
  static const List<Color> levelColors = [
    Color(0xFF3FB950),  // Level 1 - Green (Beginner)
    Color(0xFF58A6FF),  // Level 2 - Blue (Intermediate)
    Color(0xFFE040FB),  // Level 3 - Magenta (Advanced)
  ];
}
