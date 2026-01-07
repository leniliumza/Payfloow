import 'package:flutter/material.dart';

class AppColors {
  static Color primaryColor = const Color.fromRGBO(50, 250, 180, 1);
  static Color primaryAccent = const Color.fromRGBO(20, 200, 125, 1);
  static Color secondaryColor = const Color.fromRGBO(40, 100, 80, 1);
  static Color secondaryAccent = const Color.fromRGBO(30, 90, 70, 1);
  static Color titleColor = const Color.fromRGBO(200, 200, 200, 1);
  static Color textColor = const Color.fromRGBO(150, 150, 150, 1);
  static Color pendingColor = const Color.fromRGBO(190, 110, 70, 1);
  static Color pendincAccent = const Color.fromRGBO(200, 125, 60, 1);
  static Color overdueColor = const Color.fromRGBO(200, 20, 20, 1);
}

ThemeData primaryTheme = ThemeData(
  // setting the default color of the app to primaryColor
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.primaryColor,
  ),

  // scaffold color
  scaffoldBackgroundColor: AppColors.secondaryAccent,

  //
);