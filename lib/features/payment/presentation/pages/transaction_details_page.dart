import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sentra_pay/common/image_resources.dart';
import 'package:sentra_pay/core/utils/display_phone_number.dart';
import 'package:sentra_pay/core/utils/format_amount.dart';
import 'package:sentra_pay/features/payment/presentation/widgets/dotted_divider.dart';
import '../../../../common/app_colors.dart';
import '../../../../common/app_typography.dart';
import '../../../../common/common_widgets/rounded_button.dart';
import '../../../../di/injection_container.dart';
import '../../domain/entities/transaction.dart';
import '../../../trust/presentation/bloc/trust_bloc.dart';
import '../../../trust/presentation/bloc/trust_event.dart';
import '../../../trust/presentation/bloc/trust_state.dart';
import '../../../../core/constants/demo_data.dart';

class TransactionDetailsPage extends StatelessWidget {
  final Transaction transaction;

  const TransactionDetailsPage({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    final bool isApproved = transaction.status == 'APPROVED';

    // MOCK DATA: Getting the receiver and sender from the mock list for the UI
    final DemoUser receiver = kDemoUsers.firstWhere(
      (u) => u.phoneNumber == transaction.receiverPhone,
      orElse: () => DemoUser(
        name: transaction.receiverName ?? 'Unknown',
        phoneNumber: transaction.receiverPhone ?? '',
        avatar:
            'https://ui-avatars.com/api/?name=${transaction.receiverName ?? "U"}&background=random',
        role: 'Unknown',
        scenarioDescription: '',
      ),
    );

    final DemoUser sender = kDemoUsers.first;

    return BlocProvider(
      create: (context) => sl<TrustBloc>(),
      child: BlocListener<TrustBloc, TrustState>(
        listener: (context, state) {
          if (state is FraudReported) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.success700,
                behavior: SnackBarBehavior.floating,
              ),
            );
          } else if (state is TrustError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.error700,
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            systemOverlayStyle: SystemUiOverlayStyle.dark,
            title: Text('Transaction Details', style: AppTypography.h6Bold),
            centerTitle: true,
            backgroundColor: Colors.white,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: 600),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Column(
                          children: [
                            Text(
                              '${formatAmount(transaction.amount)} ${transaction.currency}',
                              style: AppTypography.h2Bold.copyWith(
                                color: AppColors.gray900,
                              ),
                            ),
                            Text(
                              'Fee: ${(transaction.amount * 0.01).toStringAsFixed(2)} ${transaction.currency}',
                              style: AppTypography.bodyLMedium.copyWith(
                                color: AppColors.gray500,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: isApproved
                                    ? AppColors.success50
                                    : AppColors.error50,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                spacing: 6,
                                children: [
                                  Icon(
                                    isApproved
                                        ? Icons.check_circle_outline_rounded
                                        : Icons.block_flipped,
                                    color: isApproved
                                        ? AppColors.success700
                                        : AppColors.error700,
                                  ),
                                  Text(
                                    transaction.status,
                                    style: AppTypography.bodyMSemiBold.copyWith(
                                      color: isApproved
                                          ? AppColors.success700
                                          : AppColors.error700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 40),
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.gray150,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: AppColors.gray150,
                            width: 2,
                          ),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _buildTransactionSection(
                              receiver: receiver,
                              sender: sender,
                            ),
                            if (transaction.riskLevel != null ||
                                transaction.explanation != null) ...[
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 10,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        _buildRiskBadge(
                                          transaction.riskLevel ?? 'UNKNOWN',
                                        ),
                                        const Spacer(),
                                        if (transaction.riskScore != null)
                                          Text(
                                            'Score: ${(transaction.riskScore!).toStringAsFixed(0)}',
                                            style: AppTypography.bodyMSemiBold,
                                          ),
                                      ],
                                    ),
                                    if (transaction.decision != null)
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 10,
                                        ),
                                        child: _buildDetailRow(
                                          'Decision',
                                          transaction.decision!,
                                        ),
                                      ),
                                    if (transaction.explanation != null) ...[
                                      Text(
                                        'Reason for refusal / Analysis:',
                                        style: AppTypography.bodyLSemiBold
                                            .copyWith(color: AppColors.gray700),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        transaction.explanation!,
                                        style: AppTypography.bodyLRegular
                                            .copyWith(color: AppColors.gray600),
                                      ),
                                    ],
                                    if (transaction.recommendedAction !=
                                        null) ...[
                                      const SizedBox(height: 12),
                                      Text(
                                        'Recommended Action',
                                        style: AppTypography.bodyLSemiBold
                                            .copyWith(color: AppColors.gray700),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        transaction.recommendedAction!,
                                        style: AppTypography.bodyLRegular
                                            .copyWith(color: AppColors.gray600),
                                      ),
                                      // _buildDetailRow(
                                      //   'Recommended Action',
                                      //   transaction.recommendedAction!,
                                      // ),
                                    ],
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),

                      const SizedBox(height: 40),
                      BlocBuilder<TrustBloc, TrustState>(
                        builder: (context, state) {
                          final bool isReported = state is FraudReported;
                          return RoundedButton(
                            label: isReported
                                ? 'Fraud Reported'
                                : 'Report Fraud (Scam/Theft)',
                            color: AppColors.error50,
                            textColor: AppColors.error700,
                            isLoading: state is TrustLoading,
                            isDisabled: isReported,
                            onTap: () {
                              context.read<TrustBloc>().add(
                                ReportFraudEvent(
                                  phoneNumber:
                                      transaction.receiverPhone ?? 'Unknown',
                                  reason:
                                      'User reported transaction as scam/fraud.',
                                  category: 'fraud',
                                ),
                              );
                            },
                          );
                        },
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoSection(String label, String value, {String? subtitle}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Text(
          label,
          style: AppTypography.bodySSemiBold.copyWith(color: AppColors.gray500),
        ),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                value,
                textAlign: TextAlign.right,
                style: AppTypography.bodyLMedium.copyWith(
                  color: AppColors.gray900,
                ),
              ),
              if (subtitle != null)
                Text(
                  subtitle,
                  style: AppTypography.bodyMRegular.copyWith(
                    color: AppColors.gray600,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _circleAvatarUser(String urlImage, bool isSender) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        CircleAvatar(radius: 20, backgroundImage: NetworkImage(urlImage)),
        Positioned(
          bottom: 0,
          right: -5,
          child: Container(
            height: 20,
            width: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.gray700,
              border: Border.all(color: AppColors.textWhite, width: 1.5),
            ),
            child: Center(
              child: SvgPicture.asset(
                isSender ? ImageResources.sendIcon : ImageResources.receiveIcon,
                colorFilter: ColorFilter.mode(
                  AppColors.textWhite,
                  BlendMode.srcIn,
                ),
                height: 16,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTransactionSection({
    required DemoUser sender,
    required DemoUser receiver,
  }) {
    final DateFormat formatter = DateFormat('dd MMM yyyy');
    final DateFormat hourFormat = DateFormat('HH : MM');
    return Container(
      decoration: BoxDecoration(
        color: AppColors.textWhite,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: [
            ListTile(
              contentPadding: EdgeInsets.all(0),
              title: Row(
                children: [
                  _circleAvatarUser(sender.avatar, true),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Icon(
                      Icons.keyboard_double_arrow_right_rounded,
                      color: AppColors.gray200,
                    ),
                  ),
                  _circleAvatarUser(receiver.avatar, false),
                ],
              ),
              trailing: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    formatter.format(transaction.createdAt),
                    style: AppTypography.bodyMMedium.copyWith(
                      color: AppColors.gray800,
                    ),
                  ),
                  Text(
                    hourFormat.format(transaction.createdAt),
                    style: AppTypography.bodySRegular.copyWith(
                      color: AppColors.gray500,
                    ),
                  ),
                ],
              ),
            ),
            DottedDivider(),
            _buildInfoSection(
              'RECIPIENT',
              transaction.receiverName ??
                  transaction.receiverPhone ??
                  'Unknown',
              subtitle: displayPhoneNumber(
                transaction.receiverPhone.toString(),
              ),
            ),
            DottedDivider(),
            _buildInfoSection('TRANSACTION ID', transaction.id),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTypography.bodyMRegular.copyWith(color: AppColors.gray600),
        ),
        Text(
          value,
          style: AppTypography.bodyMSemiBold.copyWith(color: AppColors.gray900),
        ),
      ],
    );
  }

  Widget _buildRiskBadge(String level) {
    Color color;
    switch (level.toUpperCase()) {
      case 'LOW':
        color = AppColors.success700;
        break;
      case 'MEDIUM':
        color = AppColors.warning700;
        break;
      case 'HIGH':
        color = AppColors.error700;
        break;
      default:
        color = AppColors.gray700;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Text(
        'RISK: $level',
        style: AppTypography.bodySSemiBold.copyWith(color: color),
      ),
    );
  }
}
