import 'package:flutter/material.dart';
import 'package:payflow/widgets/common/buttons/app_button_styles.dart';

class AppPrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isFullWidth;
  final bool isActive;

  const AppPrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isFullWidth = false, 
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    final button = ElevatedButton(
      style: isActive
          ? AppButtonStyles.primary
          : AppButtonStyles.secondary,
      onPressed: onPressed,
      child: Text(label),
    );

    if (isFullWidth) {
      return SizedBox(
        width: double.infinity,
        child: button,
      );
    }

    return button;
  }
}