import 'package:flutter/material.dart';

class appColors {
  static const Color primaryColor = Colors.deepOrange;
  static Color orangeShade = Colors.orange.shade50;

  // Gradient for general use
  static const LinearGradient orangeRed = LinearGradient(
    colors: [
      Color.fromRGBO(255, 146, 51, 1),
      Color.fromRGBO(232, 88, 31, 1),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Gradient specifically for bottom-rounded containers
  static const LinearGradient orangeRedHeader = LinearGradient(
    colors: [
      Color.fromRGBO(255, 146, 51, 1),
      Color.fromRGBO(232, 88, 31, 1),
    ],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient cardOrangeGradient = LinearGradient(
    colors: [
      Color(0x80FFF3E0), // transparent light orange
      Color(0x60FFF3E0), // lighter orange
      Color(0xFFFD6B03), // solid orange
    ],
    begin: Alignment.center,
    end: Alignment.bottomCenter,
  );
}
