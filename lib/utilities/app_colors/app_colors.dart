import 'package:flutter/material.dart';

class AppColors{
  static const Color appMainColor = Color(0xFF0d2c5f);
  static const Color appTextColor = Colors.black;
  static const Color authScreenBgColor = Color(0xFF36c582);
  static const Color errorColor = Color(0xFFf45555);
  static const Color successColor = Color(0xFF3fc59d);
  static const Color warningColor = Color(0xFFefef8d);
  static const Color cardBgColor = Color(0xFFf7f2fb);
  static const Color ligthBlue = Color(0xFF2C67F2);
  static const Color gray = Color(0xFF787878);

  static const LinearGradient boardDropDownItemGradient = LinearGradient(
    begin: Alignment.centerRight,
    end: Alignment.centerLeft,
    colors: [
      appMainColor,
      ligthBlue,
    ],
  );

  static const LinearGradient datePickerBackgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [appMainColor, ligthBlue, appMainColor],
    stops: [0.0, 0.5, 1.0], // defines where each color is in the gradient
  );
}