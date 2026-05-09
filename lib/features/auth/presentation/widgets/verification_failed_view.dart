import 'package:flutter/material.dart';
import 'package:sentra_pay/common/app_colors.dart';
import 'package:sentra_pay/common/app_typography.dart';
import 'package:sentra_pay/common/common_widgets/rounded_button.dart';
import 'package:sentra_pay/common/image_resources.dart';

Widget verificationFailedView(
  BuildContext context,
  String message, {
  VoidCallback? onRetry,
}) {
  return Container(
    width: double.infinity,
    padding: EdgeInsets.all(24),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(ImageResources.shield, width: 200),
        SizedBox(height: 24),
        Text(
          'Verification Failed',
          style: AppTypography.h4SemiBold.copyWith(color: AppColors.gray900),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 20),
        Text(
          'We were unable to verify your identity via your mobile network. This could be due to your current network connection or a security restriction.',
          style: AppTypography.bodyLRegular.copyWith(color: AppColors.gray600),
          textAlign: TextAlign.center,
        ),
        if (message.isNotEmpty) ...[
          SizedBox(height: 24),
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.gray50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.gray200),
            ),
            child: Text(
              'Details: $message',
              style: AppTypography.bodySRegular.copyWith(
                color: AppColors.gray500,
                fontStyle: FontStyle.italic,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
        SizedBox(height: 40),
        RoundedButton(label: 'Retour', onTap: onRetry),
      ],
    ),
  );
}
