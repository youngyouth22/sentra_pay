import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:animations/animations.dart';
import 'package:sentra_pay/common/app_colors.dart';
import 'package:sentra_pay/common/app_typography.dart';
import 'package:sentra_pay/common/image_resources.dart';
import 'package:sentra_pay/core/constants/demo_data.dart';
import '../../../../features/payment/domain/entities/transaction.dart';
import '../../../../features/payment/presentation/pages/transaction_details_page.dart';

class TransactionList extends StatelessWidget {
  final List<Transaction> transactions;

  const TransactionList({super.key, required this.transactions});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Transactions',
                style: AppTypography.h6Medium.copyWith(
                  color: AppColors.gray900,
                ),
              ),
              const Spacer(),
              if (transactions.isNotEmpty)
                Text(
                  'View All',
                  style: AppTypography.bodyLRegular.copyWith(
                    color: AppColors.gray700,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          if (transactions.isEmpty)
            _buildEmptyState()
          else
            ListView.builder(
              shrinkWrap: true,
              itemCount: transactions.length,
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final transaction = transactions[index];
                return _buildTransactionItem(context, transaction);
              },
            ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Column(
        children: [
          Image.asset(ImageResources.emptyState, width: 200),
          const SizedBox(height: 16),
          Text(
            'No transactions yet',
            style: AppTypography.h5SemiBold.copyWith(color: AppColors.gray600),
          ),
          const SizedBox(height: 6),
          Text(
            'Your payment history will appear here',
            style: AppTypography.bodyMRegular.copyWith(
              color: AppColors.gray400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionItem(BuildContext context, Transaction transaction) {
    final bool isApproved = transaction.status == 'APPROVED';
    final bool isPending = transaction.status == 'PENDING_VERIFICATION';
    final DateFormat formatter = DateFormat('MMM dd, yyyy');

    return OpenContainer(
      transitionType: ContainerTransitionType.fadeThrough,
      transitionDuration: const Duration(milliseconds: 500),
      closedElevation: 0,
      openElevation: 0,
      closedColor: Colors.transparent,
      openColor: Colors.white,
      middleColor: Colors.white,
      closedBuilder: (context, action) {
        return ListTile(
          contentPadding: EdgeInsets.zero,
          onTap: action,
          splashColor: AppColors.primary300.withAlpha(100),
          leading: CircleAvatar(
            radius: 25,
            backgroundColor: AppColors.gray100,
            backgroundImage: _getAvatar(transaction.receiverPhone),
            child: _getAvatar(transaction.receiverPhone) == null
                ? Text(
                    transaction.receiverName?.isNotEmpty == true
                        ? transaction.receiverName![0].toUpperCase()
                        : '?',
                    style: AppTypography.h6Bold.copyWith(
                      color: AppColors.gray700,
                    ),
                  )
                : null,
          ),
          title: Text(
            transaction.receiverName ?? 'Unknown Recipient',
            style: AppTypography.bodyLMedium.copyWith(color: AppColors.gray900),
          ),
          subtitle: Text(
            formatter.format(transaction.createdAt),
            style: AppTypography.bodyMRegular.copyWith(
              color: AppColors.gray600,
            ),
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${transaction.amount.toStringAsFixed(0)} ${transaction.currency}',
                style: AppTypography.bodyLMedium.copyWith(
                  color: AppColors.gray900,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                isPending ? 'PENDING' : transaction.status,
                style: AppTypography.bodySSemiBold.copyWith(
                  color: isApproved
                      ? AppColors.success700
                      : (isPending ? AppColors.warning700 : AppColors.error700),
                ),
              ),
            ],
          ),
        );
      },
      openBuilder: (context, action) {
        return TransactionDetailsPage(transaction: transaction);
      },
    );
  }

  ImageProvider? _getAvatar(String? phoneNumber) {
    if (phoneNumber == null) return null;
    try {
      final user = kDemoUsers.firstWhere((u) => u.phoneNumber == phoneNumber);
      return NetworkImage(user.avatar);
    } catch (e) {
      return null;
    }
  }
}
