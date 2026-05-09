import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sentra_pay/common/app_colors.dart';
import 'package:sentra_pay/common/app_typography.dart';
import 'package:sentra_pay/common/common_widgets/app_spacing.dart';
import 'package:sentra_pay/common/image_resources.dart';

import 'package:get_it/get_it.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sentra_pay/core/routing/session_controller.dart';
import 'package:sentra_pay/features/trust/presentation/bloc/trust_bloc.dart';
import 'package:sentra_pay/features/trust/presentation/bloc/trust_event.dart';
import 'package:sentra_pay/features/trust/presentation/bloc/trust_state.dart';
import 'package:sentra_pay/di/injection_container.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  Widget _customAppBar() {
    final sessionController = GetIt.instance<SessionController>();
    final userName = sessionController.userSession?.fullName ?? 'User';

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Row(
              spacing: 8,
              children: [
                Image.asset(ImageResources.avatarUser, width: 36, height: 36),
                Text(
                  userName,
                  style: AppTypography.bodyLSemiBold.copyWith(
                    color: AppColors.textWhite,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            enableFeedback: true,

            icon: SvgPicture.asset(
              ImageResources.searchIcon,
              colorFilter: ColorFilter.mode(
                AppColors.textWhite,
                BlendMode.srcIn,
              ),
              width: 24,
              height: 24,
            ),
          ),
          IconButton(
            onPressed: () {},
            enableFeedback: true,
            icon: SvgPicture.asset(
              ImageResources.scanIcon,
              colorFilter: ColorFilter.mode(
                AppColors.textWhite,
                BlendMode.srcIn,
              ),
              width: 24,
              height: 24,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({required String label, required String icon}) {
    return SizedBox(
      child: Column(
        spacing: AppSpacing.five,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              color: AppColors.textWhite,
            ),
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
            child: SvgPicture.asset(
              icon,
              colorFilter: ColorFilter.mode(AppColors.gray800, BlendMode.srcIn),
              width: 35,
            ),
          ),
          Text(
            label,
            style: AppTypography.bodyMRegular.copyWith(
              color: AppColors.gray700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _mainActionButton() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildActionButton(label: 'Send', icon: ImageResources.sendIcon),
        _buildActionButton(label: 'Receive', icon: ImageResources.receiveIcon),
        _buildActionButton(label: 'More', icon: ImageResources.moreIcon),
      ],
    );
  }

  Widget _buildTrustBadge(BuildContext context) {
    final sessionController = GetIt.instance<SessionController>();
    final phoneNumber = sessionController.userSession?.phoneNumber ?? '';

    return BlocProvider(
      create: (context) => sl<TrustBloc>()
        ..add(
          EvaluateTrustEvent(
            phoneNumber: phoneNumber,
            transactionAmount: 1.0,
            transactionCurrency: 'XAF',
          ),
        ),
      child: BlocBuilder<TrustBloc, TrustState>(
        builder: (context, state) {
          if (state is TrustLoading) {
            return _badgeContainer(
              child: SizedBox(
                width: 12,
                height: 12,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.textWhite,
                ),
              ),
              label: 'Checking Trust...',
              color: AppColors.gray700,
            );
          }
          if (state is TrustLoaded) {
            final score = 100 - state.evaluation.riskScore;
            final isSafe = state.evaluation.decision == 'ALLOW';
            return _badgeContainer(
              child: Icon(
                isSafe ? Icons.verified_user : Icons.gpp_maybe,
                color: AppColors.textWhite,
                size: 16,
              ),
              label: 'Trust Score: ${score.toInt()}%',
              color: isSafe ? AppColors.primary1000 : Colors.orange,
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _badgeContainer({
    required Widget child,
    required String label,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          child,
          const SizedBox(width: 6),
          Text(
            label,
            style: AppTypography.bodySRegular.copyWith(
              color: AppColors.textWhite,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.primary1000, AppColors.textWhite],
        ),
      ),
      constraints: BoxConstraints(minHeight: 300),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.twenty),
          child: Column(
            children: [
              _customAppBar(),
              const SizedBox(height: 16),
              _buildTrustBadge(context),
              const SizedBox(height: 16),
              RichText(
                text: TextSpan(
                  text: '262.350,25',
                  style: AppTypography.h2Bold.copyWith(
                    color: AppColors.gray900,
                  ),
                  children: [
                    TextSpan(
                      text: ' XAF',
                      style: AppTypography.h4Medium.copyWith(
                        color: AppColors.gray800,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              _mainActionButton(),
            ],
          ),
        ),
      ),
    );
  }
}
