import 'package:flutter/material.dart';

class AppColors {
  static const Color backgroundPrimary = Color(0xFF0E0F14);
  static const Color backgroundSecondary = Color(0xFF14151C);
  static const Color glassSurface = Color(0x0FFFFFFF); // rgba(255,255,255,0.06) -> 0.06 * 255 = 15.3 -> 0F
  static const Color glassBorder = Color(0x1AFFFFFF); // rgba(255,255,255,0.10) -> 0.10 * 255 = 25.5 -> 1A
  static const Color primaryText = Color(0xFFFFFFFF);
  static const Color secondaryText = Color(0xFFB4B6C2);
  static const Color mutedText = Color(0xFF7C7F8C);
  
  static const List<Color> buttonGradient = [
    Color(0xFF2A2E3F),
    Color(0xFF1C1F2B),
  ];
}
