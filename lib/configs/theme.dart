import 'app_colors.dart';
import 'package:flutter/material.dart';
import 'package:payflow/configs/app_colors.dart';

ThemeData primaryTheme = ThemeData(
  // setting the default color of the app to primaryColor
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.primaryColor,
  ),

  // scaffold color
  scaffoldBackgroundColor: AppColors.secondaryAccent,

  // appbar theme colors
  appBarTheme: AppBarTheme(
    backgroundColor: AppColors.secondaryAccent,
    foregroundColor: AppColors.textColor,
    surfaceTintColor: Colors.transparent,
  ),

  textTheme: TextTheme(
    bodyMedium: TextStyle(
      color: AppColors.textColor,
      fontSize: 18,
      letterSpacing: 1,
    ),
    headlineMedium: TextStyle(
      color: AppColors.textColor,
      fontSize: 18,
      letterSpacing: 1,
    ),
    titleMedium: TextStyle(
      color: AppColors.titleColor,
      fontSize: 20,
      letterSpacing: 1,
    )
  ),

  // input decoration theme
  inputDecorationTheme: InputDecoration(
    filled: true,
    fillColor: AppColors.secondaryColor.withOpacity(0.5),
    border: InputBorder.none,
    labelStyle: TextStyle(color: AppColors.textColor),
    prefixIconColor: AppColors.textColor,
  ),

  // dialog theme
  dialogTheme: DialogThemeData(
    backgroundColor: AppColors.secondaryAccent,
    surfaceTintColor: Colors.transparent,
  )
);