import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:sentra_pay/common/app_colors.dart';
import 'package:sentra_pay/common/app_typography.dart';
import 'package:sentra_pay/common/common_widgets/rounded_button.dart';
import '../../domain/entities/transaction_initiation.dart';
import '../bloc/payment_bloc.dart';
import '../bloc/payment_event.dart';

class StepUpVerificationPage extends StatefulWidget {
  final TransactionInitiation initiation;
  final PaymentBloc paymentBloc;

  const StepUpVerificationPage({
    super.key,
    required this.initiation,
    required this.paymentBloc,
  });

  @override
  State<StepUpVerificationPage> createState() => _StepUpVerificationPageState();
}

class _StepUpVerificationPageState extends State<StepUpVerificationPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  
  bool _isVerifying = false;
  bool _isSuccess = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _startVerification() async {
    setState(() {
      _isVerifying = true;
    });

    // Simulate biometric / network verification delay
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    setState(() {
      _isVerifying = false;
      _isSuccess = true;
    });

    // Dispatch the approval event
    widget.paymentBloc.add(
      ApproveTransactionEvent(transactionId: widget.initiation.transactionId),
    );

    // Short delay to show the success checkmark before popping
    await Future.delayed(const Duration(seconds: 1));
    
    if (!mounted) return;
    Navigator.pop(context, true); // true indicates success
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray900,
      body: Stack(
        children: [
          // Background ambient light
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary500.withValues(alpha: 0.2),
              ),
            ),
          ),
          Positioned(
            bottom: -100,
            left: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.blue.withValues(alpha: 0.1),
              ),
            ),
          ),
          // Blur effect
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
            child: Container(color: Colors.transparent),
          ),
          
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Spacer(),
                  // Header
                  const Icon(
                    Icons.security_rounded,
                    color: AppColors.primary1000,
                    size: 48,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Sentra Secure',
                    style: AppTypography.h2Bold.copyWith(color: AppColors.textWhite),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'To protect your account, please verify your identity to complete this transfer.',
                    textAlign: TextAlign.center,
                    style: AppTypography.bodyLRegular.copyWith(color: AppColors.gray400),
                  ),
                  const SizedBox(height: 48),

                  // Scanner UI
                  ScaleTransition(
                    scale: _scaleAnimation,
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _isSuccess 
                            ? Colors.green.withValues(alpha: 0.2)
                            : AppColors.primary1000.withValues(alpha: 0.1),
                        border: Border.all(
                          color: _isSuccess 
                              ? Colors.green 
                              : AppColors.primary1000.withValues(alpha: 0.5),
                          width: 2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: _isSuccess 
                                ? Colors.green.withValues(alpha: 0.3)
                                : AppColors.primary1000.withValues(alpha: 0.3),
                            blurRadius: 30,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Icon(
                          _isSuccess 
                              ? Icons.check_rounded 
                              : Icons.fingerprint_rounded,
                          size: 64,
                          color: _isSuccess 
                              ? Colors.green 
                              : AppColors.primary1000,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Status Text
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: Text(
                      _isSuccess
                          ? 'Identity Verified'
                          : (_isVerifying ? 'Scanning...' : 'Tap below to verify'),
                      key: ValueKey<String>(_isSuccess ? 'success' : (_isVerifying ? 'scanning' : 'idle')),
                      style: AppTypography.bodyMBold.copyWith(
                        color: _isSuccess 
                            ? Colors.green 
                            : (_isVerifying ? AppColors.primary1000 : AppColors.gray400),
                      ),
                    ),
                  ),
                  
                  const Spacer(),
                  
                  // Transaction Summary Card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.gray800.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: AppColors.white.withValues(alpha: 0.1)),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Amount',
                              style: AppTypography.bodyMRegular.copyWith(color: AppColors.gray400),
                            ),
                            Text(
                              '562.00 XAF', // Ideally this comes from the transaction
                              style: AppTypography.bodyMBold.copyWith(color: AppColors.textWhite),
                            ),
                          ],
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 12.0),
                          child: Divider(color: Colors.white10, height: 1),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Sentra Network',
                              style: AppTypography.bodyMRegular.copyWith(color: AppColors.gray400),
                            ),
                            const Icon(Icons.shield_rounded, color: Colors.green, size: 16),
                          ],
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // Action Buttons
                  if (!_isSuccess) ...[
                    RoundedButton(
                      label: _isVerifying ? 'Verifying...' : 'Verify Identity',
                      isLoading: _isVerifying,
                      onTap: _isVerifying ? null : _startVerification,
                    ),
                    const SizedBox(height: 16),
                    TextButton(
                      onPressed: _isVerifying ? null : () => Navigator.pop(context, false),
                      child: Text(
                        'Cancel Transaction',
                        style: AppTypography.bodyMBold.copyWith(color: AppColors.gray500),
                      ),
                    ),
                  ]
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
