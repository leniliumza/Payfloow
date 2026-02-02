 import 'package:flutter/material.dart';
import 'package:payflow/configs/app_colors.dart';

class AppBarView extends StatelessWidget {
  const AppBarView({
    super.key,
    required this.title,
    this.backgroundColor = AppColors.secondaryAccent,
    this.titleColor = AppColors.titleColor,
    this.onPressed,
    this.titleTextSize = 20,
    this.isBackButtonavailable = true,
    });

    final String title;
    final Color backgroundColor;
    final Color titleColor;
    final Function()? onPressed;
    final double titleTextSize;
    final bool isBackButtonavailable;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      backgroundColor: AppColors.secondaryAccent,
      titleTextStyle: TextStyle(),
    );
  }
}