import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class NeoContainer extends StatelessWidget {
  final Widget child;
  final Color? color;
  final double borderWidth;
  final Offset shadowOffset;
  final EdgeInsetsGeometry padding;
  final double? width;
  final double? height;

  const NeoContainer({
    super.key,
    required this.child,
    this.color,
    this.borderWidth = 3.0,
    this.shadowOffset = const Offset(4, 4),
    this.padding = const EdgeInsets.all(16.0),
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color ?? Colors.white,
        border: Border.all(color: AppColors.outline, width: borderWidth),
        boxShadow: [
          BoxShadow(
            color: AppColors.outline,
            offset: shadowOffset,
            blurRadius: 0,
          ),
        ],
      ),
      padding: padding,
      child: child,
    );
  }
}
