import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class NeoLinearProgressIndicator extends StatelessWidget {
  final double value;
  final double height;
  final Color? color;
  final Color? backgroundColor;

  const NeoLinearProgressIndicator({
    super.key,
    required this.value,
    this.height = 24.0,
    this.color,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.white,
        border: Border.all(color: AppColors.outline, width: 3.0),
        boxShadow: const [
          BoxShadow(
            color: AppColors.outline,
            offset: Offset(4, 4),
            blurRadius: 0,
          ),
        ],
      ),
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: value.clamp(0.0, 1.0),
        child: Container(color: color ?? AppColors.mint),
      ),
    );
  }
}
