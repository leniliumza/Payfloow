import 'package:flutter/material.dart';
import 'package:payflow/widgets/common/buttons/app_button_styles.dart';

class AppSecondaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppButtonStyles? style;
  final bool isActive;

  const AppSecondaryButton({
    super.key, 
    required this.label,
    this.onPressed,
    this.style,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      child: Text(label),
      style: AppButtonStyles.secondary,
    );
  }
}