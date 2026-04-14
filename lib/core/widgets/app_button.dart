import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

enum AppButtonType { primary, danger, dangerDark, outline, white }

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final AppButtonType type;
  final IconData? icon;

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.type = AppButtonType.primary,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: _getButtonStyle(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 20),
              const SizedBox(width: 8),
            ],
            Text(
              text,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: _getTextColor(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  ButtonStyle _getButtonStyle() {
    Color backgroundColor;
    Color borderColor = Colors.transparent;

    switch (type) {
      case AppButtonType.danger:
        backgroundColor = AppColors.danger;
        break;
      case AppButtonType.dangerDark:
        backgroundColor = AppColors.dangerDark;
        break;
      case AppButtonType.outline:
        backgroundColor = Colors.transparent;
        borderColor = AppColors.textWhite;
        break;
      case AppButtonType.white:
        backgroundColor = AppColors.card;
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
    } else if (type == AppButtonType.white) {
      return AppColors.danger; // White button text defaults to danger for Call 911
    }
    return AppColors.textWhite;
  }
}
