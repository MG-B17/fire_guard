import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

enum AppButtonType { primary, danger, outline }

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final AppButtonType type;

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.type = AppButtonType.primary,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: _getButtonStyle(),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: _getTextColor(),
          ),
        ),
      ),
    );
  }

  ButtonStyle _getButtonStyle() {
    Color backgroundColor;
    Color borderColor = Colors.transparent;

    switch (type) {
      case AppButtonType.danger:
        backgroundColor = AppColors.dangerDark;
        break;
      case AppButtonType.outline:
        backgroundColor = Colors.transparent;
        borderColor = AppColors.textWhite;
        break;
      case AppButtonType.primary:
      default:
        backgroundColor = AppColors.primary;
        break;
    }

    return ElevatedButton.styleFrom(
      backgroundColor: backgroundColor,
      foregroundColor: _getTextColor(),
      padding: const EdgeInsets.symmetric(vertical: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: borderColor, width: 2),
      ),
      elevation: type == AppButtonType.outline ? 0 : 2,
    );
  }

  Color _getTextColor() {
    if (type == AppButtonType.outline) {
      return AppColors.textWhite;
    }
    return AppColors.textWhite;
  }
}
