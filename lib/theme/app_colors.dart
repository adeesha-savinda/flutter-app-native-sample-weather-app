import 'package:flutter/material.dart';

class AppColors {
  static const Color blue = Color.fromARGB(255, 97, 183, 254);
  static const Color lightBlue = Color.fromARGB(255, 245, 251, 255);
  static const Color backgroundTopColor = Color(0xFFE3F2FD);

  // Text colors
  static const Color textPrimary = Color.fromARGB(255, 0, 105, 161);
  static const Color textSecondary = Color.fromARGB(255, 36, 96, 142);

  // Gradient definitions
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [backgroundTopColor, Colors.white],
  );

  static const LinearGradient buttonGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [blue, lightBlue],
  );
}
