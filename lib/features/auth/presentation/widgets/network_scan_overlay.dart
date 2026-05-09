import 'package:flutter/material.dart';
import 'package:sentra_pay/common/app_colors.dart';
import 'package:sentra_pay/common/app_typography.dart';
import 'dart:ui';

class NetworkScanOverlay extends StatelessWidget {
  final String message;
  final bool isError;

  const NetworkScanOverlay({
    super.key,
    required this.message,
    this.isError = false,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Glassmorphism background
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(color: Colors.white.withValues(alpha: 0.65)),
        ),
        Material(
          color: Colors.transparent,
          child: Center(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 32),
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: AppTypography.bodySRegular.copyWith(
                      color: isError ? Colors.redAccent : Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildProgressSteps(),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProgressSteps() {
    final List<String> steps = [
      'SIM Card Integrity',
      'Network Auth Tunnel',
      'Identity Retrieval',
    ];

    int currentStep = 0;
    if (message.contains('SIM-Swap')) currentStep = 0;
    if (message.contains('Number Verification') ||
        message.contains('callback')) {
      currentStep = 1;
    }
    if (message.contains('KYC') || message.contains('profile')) currentStep = 2;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 25,
      children: List.generate(steps.length, (index) {
        bool isCompleted = index < currentStep;
        bool isActive = index == currentStep;

        return Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.end,
          spacing: 12,
          children: [
            // Icon(
            //   isCompleted
            //       ? Icons.check_circle
            //       : (isActive ? Icons.sync : Icons.radio_button_unchecked),
            //   size: 16,
            //   color: isCompleted
            //       ? Colors.greenAccent
            //       : (isActive ? AppColors.primary1000 : Colors.white24),
            // ),
            SizedBox(
              width: 30,
              height: 30,
              child: isActive
                  ? SizedBox(
                      height: 28,
                      width: 28,
                      child: const CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppColors.gray800,
                        ),
                        strokeWidth: 2.5,
                      ),
                    )
                  : Container(
                      height: 28,
                      width: 28,
                      decoration: BoxDecoration(
                        color: isCompleted
                            ? AppColors.gray800
                            : Colors.transparent,
                        border: isActive
                            ? null
                            : Border.all(color: AppColors.gray800, width: 2.4),
                        shape: BoxShape.circle,
                      ),
                      child: isCompleted
                          ? Icon(
                              Icons.check_rounded,

                              size: 20,
                              color: AppColors.textWhite,
                            )
                          : null,
                    ),
            ),
            Text(
              steps[index],
              textAlign: TextAlign.left,
              style: AppTypography.h6Medium.copyWith(
                color: isActive || isCompleted
                    ? AppColors.gray900
                    : AppColors.gray600,
              ),
            ),
          ],
        );
      }),
    );
  }
}
