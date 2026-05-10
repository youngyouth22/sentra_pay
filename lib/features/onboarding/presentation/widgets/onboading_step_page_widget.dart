import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:sentra_pay/common/app_colors.dart';
import 'package:sentra_pay/common/app_typography.dart';
import 'package:sentra_pay/common/common_widgets/app_spacing.dart';

class OnboadingStepPageWidget extends StatelessWidget {
  final ThemeData theme;
  final String image;
  final String title;
  final String subTitle;
  final Color backColor;

  const OnboadingStepPageWidget({
    super.key,
    required this.theme,
    required this.image,
    required this.title,
    required this.subTitle,
    required this.backColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Image area
        Expanded(
          flex: 11,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Positioned(
              //   top: -50,
              //   child: ImageFiltered(
              //     imageFilter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
              //     child: Container(
              //       width: MediaQuery.of(context).size.width * 0.8,
              //       height: MediaQuery.of(context).size.width * 0.8,
              //       decoration: BoxDecoration(
              //         color: backColor.withValues(alpha: 0.5),
              //         shape: BoxShape.circle,
              //       ),
              //     ),
              //   ),
              // ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: Transform.scale(
                  scale: 1,
                  child: Image.asset(image, fit: BoxFit.contain),
                ),
              ),
            ],
          ),
        ),
        // Text area
        Expanded(
          flex: 9,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.twenty),
            decoration: const BoxDecoration(color: AppColors.white),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.h3Bold.copyWith(
                    color: AppColors.gray900,
                    height: 1.2,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  subTitle,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.bodyXlRegular.copyWith(
                    color: AppColors.gray600,
                  ),
                  textAlign: TextAlign.center,
                ),
                // Spacer for the Page Indicator which is positioned at bottom: 20 in parent
                const SizedBox(height: 60),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
