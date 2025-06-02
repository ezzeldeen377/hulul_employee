import 'package:flutter/material.dart';

class AppColors {
  // Primary colors
  static const Color transparent = Colors.transparent;
  static const Color white = Color(0xFFFFFFFF);
  static const Color orange = Color(0xFFFF5E2C);
  static const Color darkBlack = Color(0xFF1A1A1A);
  static const Color grey = Color(0xFF909090);
  static const Color primaryOrange = Color(0xFFF15929);
  static const Color deepBlack = Color(0xFF0D0D12);
  static const Color lightGrey = Color(0xFFDFE1E7);
  static const Color lighterGrey = Color(0xFFF4F4F4);
  static const Color deepGrey = Color(0xFFBEBEBE);
  static const Color lightblue = Color(0xFFCBD5E1);
  static const Color lightOrange = Color(0xFFFF845D);
  static const Color deepblue = Color(0xFF475569);
  static const Color asscentOrange = Color(0xFFF69722);

  // Gradient colors
  static const Color gradientOrangeLight = Color(0xFFFF8E6A);
  static const Color gradientOrangeDark = Color(0xFFD24927);

  // Gradient
  static const LinearGradient orangeGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.1, 0.9],
    colors: [gradientOrangeLight, gradientOrangeDark],
  );
}
