import 'package:flutter/material.dart';
import 'package:sentra_pay/common/app_colors.dart';
import 'package:sentra_pay/common/app_typography.dart';

/// Simple rounded button counterpart to simple button
class RoundedButtonLite extends StatelessWidget {
  const RoundedButtonLite({
    this.onTap,
    required this.label,
    this.color,
    this.width,
    this.height,
    this.style,
    this.splashColor,
    this.borderRadius,
    this.child,
    this.border,
    this.isDisabled = false,
    super.key,
  });
  final VoidCallback? onTap;
  final String label;
  final Color? color;
  final double? width;
  final double? height;
  final TextStyle? style;
  final Color? splashColor;
  final BorderRadius? borderRadius;
  final Widget? child;
  final BoxBorder? border;
  final bool isDisabled;

  @override
  Widget build(BuildContext context) {
    final bool effectiveDisabled = isDisabled || onTap == null;

    return Material(
      color: effectiveDisabled
          ? AppColors.gray200.withValues(alpha: .30)
          : (color ?? AppColors.gray200.withValues(alpha: .60)),
      borderRadius: borderRadius ?? BorderRadius.circular(100),
      child: InkWell(
        borderRadius: borderRadius ?? BorderRadius.circular(100),
        splashColor: splashColor ?? AppColors.gray900.withAlpha(30),
        onTap: effectiveDisabled ? null : onTap,
        child: Container(
          width: (width ?? 183),
          height: (height ?? 50),
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: borderRadius ?? BorderRadius.circular(100),
            border: border,
          ),
          alignment: Alignment.center,
          child:
              child ??
              Text(
                label,
                style: (style ?? AppTypography.bodyLBold).copyWith(
                  color: effectiveDisabled
                      ? AppColors.gray500
                      : AppColors.gray900,
                ),
              ),
        ),
      ),
    );
  }
}

