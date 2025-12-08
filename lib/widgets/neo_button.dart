import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class NeoButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? color;
  final Color? textColor;
  final double width;
  final double height;
  final double borderRadius;

  const NeoButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.color,
    this.textColor,
    this.width = double.infinity,
    this.height = 56.0,
    this.borderRadius = 0.0,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: color ?? AppColors.electricBlue,
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(color: AppColors.outline, width: 3.0),
          boxShadow: [
            BoxShadow(
              color: AppColors.outline,
              offset: const Offset(4, 4),
              blurRadius: 0,
            ),
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: textColor ?? AppColors.outline,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }
}
