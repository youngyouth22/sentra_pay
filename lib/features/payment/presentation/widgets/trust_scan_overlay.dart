import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:sentra_pay/common/app_colors.dart';
import 'package:sentra_pay/common/app_typography.dart';
import 'package:sentra_pay/features/payment/domain/entities/transaction_initiation.dart';

class TrustScanOverlay extends StatefulWidget {
  final TransactionInitiation initiation;
  final VoidCallback onComplete;

  const TrustScanOverlay({
    super.key,
    required this.initiation,
    required this.onComplete,
  });

  @override
  State<TrustScanOverlay> createState() => _TrustScanOverlayState();
}

class _TrustScanOverlayState extends State<TrustScanOverlay> {
  int _currentStep = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startSequence();
  }

  void _startSequence() {
    _timer = Timer.periodic(const Duration(milliseconds: 1500), (timer) {
      if (_currentStep < 4) {
        setState(() {
          _currentStep++;
        });
      } else {
        timer.cancel();
        Future.delayed(const Duration(milliseconds: 2000), widget.onComplete);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(color: Colors.black.withValues(alpha: 0.85)),
        ),
        Material(
          color: Colors.transparent,
          child: Center(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              padding: const EdgeInsets.all(24),
              child: _buildProgressSteps(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProgressSteps() {
    final steps = [
      {'title': 'Analyzing Network & Device', 'value': 'Secure'},
      {
        'title': 'Evaluating Risk Profile',
        'value': widget.initiation.riskLevel ?? 'N/A',
      },
      {
        'title': 'Calculating Trust Score',
        'value': '${(100 - widget.initiation.riskScore).toInt()}/100',
      },
      {
        'title': 'Finalizing Decision',
        'value': widget.initiation.decision ?? 'UNKNOWN',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      spacing: 24,
      children: List.generate(steps.length, (index) {
        bool isCompleted = index < _currentStep;
        bool isActive = index == _currentStep;
        bool isPending = index > _currentStep;
        Color _itemColor = Colors.white24;
        if (isActive) _itemColor = AppColors.textWhite;
        if (isCompleted) _itemColor = AppColors.textWhite;

        return Row(
          children: [
            SizedBox(
              width: 24,
              height: 24,
              child: isActive
                  ? const CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppColors.textWhite,
                      ),
                      strokeWidth: 2,
                    )
                  : Container(
                      decoration: BoxDecoration(
                        color: isCompleted
                            ? AppColors.textWhite
                            : Colors.transparent,
                        border: isPending
                            ? Border.all(color: Colors.white24, width: 2)
                            : null,
                        shape: BoxShape.circle,
                      ),
                      child: isCompleted
                          ? const Icon(
                              Icons.check,
                              size: 16,
                              color: AppColors.gray900,
                            )
                          : null,
                    ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    steps[index]['title']!,
                    style: AppTypography.bodyMBold.copyWith(
                      color: isActive || isCompleted
                          ? AppColors.textWhite
                          : AppColors.gray500,
                    ),
                  ),
                  if (isCompleted)
                    AnimatedOpacity(
                      opacity: 1.0,
                      duration: const Duration(milliseconds: 300),
                      child: Padding(
                        padding: const EdgeInsets.only(top: 4.0),
                        child: Text(
                          steps[index]['value']!,
                          style: AppTypography.bodySBold.copyWith(
                            color: _getValueColor(
                              index,
                              steps[index]['value']!,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }

  Color _getValueColor(int index, String value) {
    if (index == 0) return Colors.greenAccent; // Secure
    if (index == 1) {
      if (value == 'LOW') return Colors.greenAccent;
      if (value == 'MEDIUM') return Colors.orangeAccent;
      return Colors.redAccent;
    }
    if (index == 2) {
      int score = int.tryParse(value.split('/').first) ?? 0;
      if (score >= 80) return Colors.greenAccent;
      if (score >= 50) return Colors.orangeAccent;
      return Colors.redAccent;
    }
    if (index == 3) {
      if (value == 'ALLOW' || value == 'APPROVED') return Colors.greenAccent;
      if (value == 'REVIEW' || value == 'STEP_UP' || value == 'CHALLENGE' || value == 'MEDIUM') return Colors.orangeAccent;
      return Colors.redAccent;
    }
    return AppColors.textWhite;
  }
}
