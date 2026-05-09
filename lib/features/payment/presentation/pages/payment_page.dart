import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sentra_pay/common/app_colors.dart';
import 'package:sentra_pay/common/app_typography.dart';
import 'package:sentra_pay/common/common_widgets/rounded_button.dart';
import 'package:sentra_pay/core/constants/demo_data.dart';
import 'package:sentra_pay/core/utils/display_phone_number.dart';
import 'package:sentra_pay/di/injection_container.dart';
import 'package:sentra_pay/features/trust/presentation/bloc/trust_bloc.dart';
import 'package:sentra_pay/features/trust/presentation/bloc/trust_state.dart';
import 'package:sentra_pay/features/payment/presentation/bloc/payment_bloc.dart';
import 'package:sentra_pay/features/payment/presentation/bloc/payment_event.dart';
import 'package:sentra_pay/features/payment/presentation/bloc/payment_state.dart';
import 'package:sentra_pay/features/security/presentation/bloc/security_bloc.dart';
import 'package:sentra_pay/features/security/presentation/bloc/security_event.dart';
import 'package:sentra_pay/features/security/presentation/bloc/security_state.dart';

import 'package:sentra_pay/features/payment/presentation/widgets/number_keyboard.dart';
import 'package:sentra_pay/features/payment/presentation/widgets/trust_scan_overlay.dart';
import 'step_up_verification_page.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  double _amount = 0;
  String _amountString = "0";
  DemoUser? _selectedUser;
  bool _isSafeTradeEnabled = false;

  @override
  void initState() {
    super.initState();
    if (kDemoUsers.isNotEmpty) {
      _selectedUser = kDemoUsers[0];
    }
  }

  void _onKeyPress(String value) {
    setState(() {
      if (value == "back") {
        if (_amountString.isNotEmpty) {
          _amountString = _amountString.substring(0, _amountString.length - 1);
        }
      } else {
        if (_amountString.length < 10) _amountString += value;
      }

      if (_amountString.isEmpty || _amountString == ".") {
        _amount = 0;
      } else {
        _amount = double.tryParse(_amountString) ?? _amount;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<TrustBloc>()),
        BlocProvider(create: (context) => sl<SecurityBloc>()),
      ],
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          elevation: 0,
          leading: const BackButton(color: AppColors.textWhite),
          centerTitle: true,
          title: Text(
            'Send Money',
            style: AppTypography.h4SemiBold.copyWith(
              color: AppColors.textWhite,
            ),
          ),
        ),
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_selectedUser != null)
                _buildContactTile(user: _selectedUser!),

              const SizedBox(height: 16),
              Expanded(
                child: NumberKeyboard(
                  amount: _amount,
                  onKeyPress: _onKeyPress,
                  child: _buildSafeTradeToggle(),
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: _buildPaymentAction(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactTile({required DemoUser user}) {
    return ListTile(
      onTap: () => _showContactSelectionBottomSheet(context),
      leading: CircleAvatar(
        radius: 20,
        backgroundColor: AppColors.gray800,
        backgroundImage: NetworkImage(user.avatar),
      ),
      title: Text(
        user.name,
        maxLines: 1,
        style: AppTypography.bodyXlMedium.copyWith(
          color: AppColors.textWhite,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      subtitle: Text(
        displayPhoneNumber(user.phoneNumber),
        style: AppTypography.bodyLRegular.copyWith(color: AppColors.gray400),
      ),
      trailing: const Icon(
        Icons.keyboard_arrow_down_rounded,
        color: AppColors.gray400,
        size: 28,
      ),
    );
  }

  void _showContactSelectionBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.gray900,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 12),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.gray600,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Select Recipient',
                style: AppTypography.h5Bold.copyWith(
                  color: AppColors.textWhite,
                ),
              ),
              const SizedBox(height: 16),
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: kDemoUsers.length,
                  itemBuilder: (context, index) {
                    final u = kDemoUsers[index];
                    final isSelected = _selectedUser == u;
                    return ListTile(
                      onTap: () {
                        setState(() {
                          _selectedUser = u;
                        });
                        Navigator.pop(context);
                      },
                      leading: CircleAvatar(
                        radius: 20,
                        backgroundImage: NetworkImage(u.avatar),
                      ),
                      title: Text(
                        u.name,
                        style: AppTypography.bodyLMedium.copyWith(
                          color: AppColors.textWhite,
                        ),
                      ),
                      subtitle: Text(
                        displayPhoneNumber(u.phoneNumber),
                        style: AppTypography.bodySRegular.copyWith(
                          color: AppColors.gray400,
                        ),
                      ),
                      trailing: isSelected
                          ? const Icon(
                              Icons.check_circle,
                              color: AppColors.textWhite,
                            )
                          : null,
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSafeTradeToggle() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.gray800.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.2)),
      ),
      child: SwitchListTile(
        activeThumbColor: AppColors.textWhite,
        title: Text(
          'Enable Safe Trade (Escrow)',
          style: AppTypography.bodyLMedium.copyWith(color: AppColors.textWhite),
        ),
        subtitle: Text(
          'Funds are locked until you meet the seller and verify the item.',
          style: AppTypography.bodyMRegular.copyWith(color: AppColors.gray500),
        ),
        value: _isSafeTradeEnabled,
        onChanged: (val) => setState(() => _isSafeTradeEnabled = val),
      ),
    );
  }

  Widget _buildPaymentAction() {
    return BlocConsumer<PaymentBloc, PaymentState>(
      listener: (context, state) {
        if (state is PaymentSuccess) {
          showDialog(
            context: context,
            barrierColor: Colors.transparent,
            barrierDismissible: false,
            builder: (dialogContext) => TrustScanOverlay(
              initiation: state.initiation,
              onComplete: () {
                Navigator.pop(dialogContext);

                if (state.initiation.requiresChallenge) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => StepUpVerificationPage(
                        initiation: state.initiation,
                        paymentBloc: context.read<PaymentBloc>(),
                      ),
                    ),
                  ).then((success) {
                    if (success == true) {
                      _showSuccessOverlay(context, isEscrow: false);
                    }
                  });
                } else if (!state.initiation.approved) {
                  _showBlockedDialog(
                    context,
                    state.initiation.explanation ?? 'Security Risk',
                  );
                } else {
                  _showSuccessOverlay(context, isEscrow: false);
                }
              },
            ),
          );
        } else if (state is EscrowSuccess) {
          _showEscrowDashboard(context, state.escrow.escrowId);
        } else if (state is PaymentError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        bool isBlocked = false;
        final trustState = context.watch<TrustBloc>().state;
        if (trustState is TrustLoaded &&
            trustState.evaluation.decision == 'BLOCK') {
          isBlocked = true;
        }

        return RoundedButton(
          label: _isSafeTradeEnabled
              ? 'Create Secure Escrow'
              : 'Send Money Now',
          color: isBlocked ? AppColors.gray300 : AppColors.textWhite,
          textColor: isBlocked ? AppColors.gray600 : AppColors.gray900,
          isLoading: state is PaymentLoading,
          isDisabled: _selectedUser == null || isBlocked,
          onTap: () {
            if (_isSafeTradeEnabled) {
              context.read<PaymentBloc>().add(
                CreateEscrowEvent(
                  amount: _amount,
                  receiverPhone: _selectedUser!.phoneNumber,
                ),
              );
            } else {
              context.read<PaymentBloc>().add(
                InitiateTransactionEvent(
                  amount: _amount,
                  phoneNumber: _selectedUser!.phoneNumber,
                  receiverName: _selectedUser!.name,
                ),
              );
            }
          },
        );
      },
    );
  }

  void _showBlockedDialog(BuildContext context, String reason) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Icon(Icons.block, size: 64, color: Colors.red),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Transaction Blocked', style: AppTypography.h3Bold),
            const SizedBox(height: 12),
            Text(
              'This transaction was automatically blocked by Sentra Security Engine.\n\nReason: $reason',
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          RoundedButton(
            label: 'Close',
            onTap: () => Navigator.pop(dialogContext),
          ),
        ],
      ),
    );
  }

  void _showChallengeDialog(BuildContext context, String transactionId) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Icon(
          Icons.security_update_warning,
          size: 64,
          color: Colors.orange,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Step-up Authentication', style: AppTypography.h3Bold),
            const SizedBox(height: 12),
            const Text(
              'Sentra network detected a high-risk activity (SIM Swap/New Device). Please verify your identity to proceed.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.gray900),
            onPressed: () {
              Navigator.pop(dialogContext);
              _showSuccessOverlay(context, isEscrow: false);
            },
            child: const Text('Verify with Biometrics'),
          ),
        ],
      ),
    );
  }

  void _showEscrowDashboard(BuildContext context, String escrowId) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      enableDrag: true,
      showDragHandle: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (modalContext) => BlocProvider.value(
        value: context.read<SecurityBloc>(),
        child: Container(
          height: MediaQuery.of(context).size.height * 0.7,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Text('Funds Locked in Escrow', style: AppTypography.h3Bold),
              const SizedBox(height: 8),
              Text(
                'Transaction ID: $escrowId',
                style: AppTypography.bodySRegular,
              ),
              const Spacer(),
              _buildGeofenceStatus(),
              const Spacer(),
              const Text(
                'Meet the seller and inspect the item. Once you are satisfied, release the funds using network verification.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              _buildReleaseButton(context, escrowId, modalContext),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGeofenceStatus() {
    return GeofenceStatusWidget(selectedUser: _selectedUser!);
  }

  Widget _buildReleaseButton(
    BuildContext context,
    String escrowId,
    BuildContext modalContext,
  ) {
    return BlocBuilder<SecurityBloc, SecurityState>(
      builder: (context, state) {
        final canRelease = state is GeofenceLoaded && state.result.withinArea;
        return RoundedButton(
          label: 'Release Funds Now',
          isDisabled: !canRelease,
          onTap: () {
            Navigator.pop(modalContext);
            _showSuccessOverlay(context, isEscrow: true);
          },
        );
      },
    );
  }

  void _showSuccessOverlay(BuildContext context, {required bool isEscrow}) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle, size: 80, color: Colors.green),
            const SizedBox(height: 24),
            Text(
              isEscrow ? 'Funds Released!' : 'Transfer Sent!',
              style: AppTypography.h3Bold,
            ),
            const SizedBox(height: 16),
            const Text(
              'The transaction has been processed securely via Sentra Gateway.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            RoundedButton(
              label: 'Done',
              onTap: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class GeofenceStatusWidget extends StatefulWidget {
  final DemoUser selectedUser;

  const GeofenceStatusWidget({super.key, required this.selectedUser});

  @override
  State<GeofenceStatusWidget> createState() => _GeofenceStatusWidgetState();
}

class _GeofenceStatusWidgetState extends State<GeofenceStatusWidget> {
  bool _simulateAtLocation = true;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SecurityBloc, SecurityState>(
      builder: (context, state) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (state is SecurityLoading)
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: CircularProgressIndicator(),
              )
            else if (state is GeofenceLoaded) ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: state.result.withinArea
                      ? Colors.green.withValues(alpha: 0.1)
                      : Colors.red.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Icon(
                      state.result.withinArea
                          ? Icons.location_on
                          : Icons.location_off,
                      color: state.result.withinArea
                          ? Colors.green
                          : Colors.red,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        state.result.withinArea
                            ? 'Network Verification: You are at the exchange location.'
                            : 'Security Alert: You are not at the delivery location.',
                        style: AppTypography.bodySBold.copyWith(
                          color: state.result.withinArea
                              ? Colors.green
                              : Colors.red,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],
            SwitchListTile(
              title: Text(
                'Simulate :',
                style: AppTypography.bodyMRegular.copyWith(
                  color: AppColors.gray900,
                ),
              ),
              subtitle: Text(
                _simulateAtLocation
                    ? 'Be at the meeting location'
                    : 'Be 10km away',
                style: AppTypography.bodySRegular.copyWith(
                  color: AppColors.gray600,
                ),
              ),
              value: _simulateAtLocation,
              activeThumbColor: AppColors.primary1000,
              contentPadding: EdgeInsets.zero,
              onChanged: (val) {
                setState(() {
                  _simulateAtLocation = val;
                });
              },
            ),
            const SizedBox(height: 16),
            RoundedButton(
              label: 'Check Network Location',
              color: AppColors.gray200,
              style: AppTypography.bodyMBold.copyWith(color: AppColors.gray900),
              onTap: () {
                context.read<SecurityBloc>().add(
                  CheckGeofenceEvent(
                    phoneNumber: widget.selectedUser.phoneNumber,
                    latitude: _simulateAtLocation ? 4.0511 : 4.1500,
                    longitude: _simulateAtLocation ? 9.7679 : 9.8500,
                    radius: 100,
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
