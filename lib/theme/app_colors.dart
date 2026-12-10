import 'package:flutter/material.dart';

/// Brand colours, matching lib/constants/app_colors.dart in the OutSpotted app.
class AppColors {
  static const primary = Color(0xFF6466F1);
  static const primaryStrong = Color(0xFF5B50E8);
  static const secondary = Color(0xFF2471FF);
  static const orange = Color(0xFFFF881A);
  static const green = Color(0xFF4ABC49);

  // Dark site palette
  static const bg = Color(0xFF0B0B14);
  static const bgAlt = Color(0xFF12121F);
  static const surface = Color(0xFF1A1A2B);
  static const border = Color(0x14FFFFFF);
  static const text = Color(0xFFF3F4F6);
  static const textMuted = Color(0xFF9CA3AF);
}

/// Layout breakpoints shared by all sections.
class Breakpoints {
  static const mobile = 760.0;
  static const tablet = 900.0;
  static const maxContent = 1120.0;
}
