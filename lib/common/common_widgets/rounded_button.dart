import 'package:flutter/material.dart';
import 'package:sentra_pay/common/app_colors.dart';
import 'package:sentra_pay/common/app_typography.dart';

/// Simple rounded button counterpart to simple button
class RoundedButton extends StatelessWidget {
  const RoundedButton({
    this.onTap,
    required this.label,
    this.color,
    this.width,
    this.height,
    this.style,
    this.textColor,
    this.splashColor,
    this.isLoading = false,
    this.isDisabled = false,
    super.key,
  });
  final VoidCallback? onTap;
  final String label;
  final Color? color;
  final Color? textColor;
  final double? width;
  final double? height;
  final TextStyle? style;
  final Color? splashColor;
  final bool isLoading;
  final bool isDisabled;

  @override
  Widget build(BuildContext context) {
    final bool effectiveDisabled = isDisabled || isLoading || onTap == null;

    return Material(
      color: effectiveDisabled
          ? AppColors.gray300
          : (color ?? AppColors.gray900),
      borderRadius: BorderRadius.circular(100),
      child: InkWell(
        borderRadius: BorderRadius.circular(100),
        splashColor: splashColor ?? AppColors.white.withAlpha(30),
        onTap: effectiveDisabled ? null : onTap,
        child: Container(
          width: width ?? double.infinity,
          height: (height ?? 50),
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(100),
          ),
          alignment: Alignment.center,
          child: isLoading
              ? SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      textColor ?? AppColors.white,
                    ),
                  ),
                )
              : Text(
                  label,
                  style:
                      style ??
                      AppTypography.bodyLBold.copyWith(
                        color: effectiveDisabled
                            ? AppColors.gray500
                            : textColor ?? AppColors.white,
                      ),
                ),
        ),
      ),
    );
  }
}
