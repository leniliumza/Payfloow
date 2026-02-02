import 'package:flutter/material.dart';
import 'package:payflow/configs/app_colors.dart';

class AppButtonStyles {
  AppButtonStyles._();

  // TODO: Redesign the button styles. Maybe next time, go for a non static approach to styling

  static ButtonStyle primary = ButtonStyle(
    backgroundColor: MaterialStateProperty.resolveWith(
      (states) {
        if (states.contains(MaterialState.disabled)) {
          return AppColors.primaryAccent;
        }
        return AppColors.primaryAccent;
      }
    ),

    foregroundColor: MaterialStateProperty.all(Colors.white),
    textStyle: MaterialStateProperty.all(
      const TextStyle(fontWeight: FontWeight.w600),
    ),

    padding: MaterialStateProperty.all(
      const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
    ),
    
    shape: MaterialStateProperty.all(
      RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    ),

    elevation: MaterialStateProperty.all(2),
  );

  static ButtonStyle secondary = ButtonStyle(
    backgroundColor: MaterialStateProperty.all(AppColors.secondaryColor),
    textStyle: MaterialStateProperty.all(
      TextStyle(
        fontWeight: FontWeight.w600,
      )
    ),
    foregroundColor: MaterialStateProperty.all(Colors.white),
    side: MaterialStateProperty.all(
      const BorderSide(color: AppColors.secondaryAccent),
    ),
    
    padding: MaterialStateProperty.all(
      const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
    ),

    shape: MaterialStateProperty.all(
      RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),

    elevation: MaterialStateProperty.all(1),
  );
}

