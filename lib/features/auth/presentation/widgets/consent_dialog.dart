import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:sentra_pay/common/app_colors.dart';
import 'package:sentra_pay/common/app_typography.dart';

class ConsentDialog extends StatelessWidget {
  final VoidCallback onAccept;
  final String phoneNumber;

  const ConsentDialog({
    super.key,
    required this.onAccept,
    required this.phoneNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child:
          Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Network Verification Consent',
                      textAlign: TextAlign.center,
                      style: AppTypography.h5SemiBold.copyWith(
                        color: AppColors.gray800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Subtitle
                    Text(
                      'Sentra Pay needs to verify your phone number ($phoneNumber) directly with your mobile network operator.',
                      textAlign: TextAlign.center,
                      style: AppTypography.bodyLRegular.copyWith(
                        color: AppColors.gray600,
                      ),
                    ),
                    const SizedBox(height: 32),
                    // Buttons Row
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => Navigator.pop(context),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              side: const BorderSide(color: AppColors.gray150),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(50),
                              ),
                            ),
                            child: Text(
                              'Cancel',
                              style: AppTypography.bodyLMedium.copyWith(
                                color: AppColors.gray900,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                              onAccept();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.gray900,
                              foregroundColor: AppColors.white,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(50),
                              ),
                            ),
                            child: Text(
                              'I Consent',
                              style: AppTypography.bodyLMedium,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              )
              .animate()
              .scale(
                duration: 400.ms,
                curve: Curves.easeOutBack,
                begin: const Offset(0.8, 0.8),
              )
              .fade(duration: 300.ms),
    );
  }

  /// Displays the logout dialog.
  static void show(
    BuildContext context, {
    required VoidCallback onAccept,
    required String phoneNumber,
  }) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      builder: (context) =>
          ConsentDialog(onAccept: onAccept, phoneNumber: phoneNumber),
    );
  }
}
