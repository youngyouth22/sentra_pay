import 'package:flutter/material.dart';
import 'package:sentra_pay/common/app_colors.dart';
import 'package:sentra_pay/common/app_typography.dart';

class SignalInsightGrid extends StatelessWidget {
  final Map<String, dynamic>? signals;
  final String decision;

  const SignalInsightGrid({
    super.key,
    this.signals,
    required this.decision,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'NETWORK SIGNALS (NaC)',
            style: AppTypography.bodySMedium.copyWith(
              color: AppColors.gray600,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 12),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 2.5,
            children: [
              _buildSignalItem(
                icon: Icons.sim_card,
                label: 'SIM Risk',
                value: signals?['sim_swap_risk']?['detail'] ?? 'VERIFIED',
                isPositive: (signals?['sim_swap_risk']?['score_contribution'] ?? 0) < 10,
              ),
              _buildSignalItem(
                icon: Icons.people,
                label: 'Reports',
                value: signals?['community_reports']?['detail'] ?? 'CLEAN',
                isPositive: (signals?['community_reports']?['score_contribution'] ?? 0) < 5,
              ),
              _buildSignalItem(
                icon: Icons.location_on,
                label: 'Geofence',
                value: signals?['geofence_anomaly']?['detail'] ?? 'STABLE',
                isPositive: (signals?['geofence_anomaly']?['score_contribution'] ?? 0) < 10,
              ),
              _buildSignalItem(
                icon: Icons.verified_user,
                label: 'ID Source',
                value: 'OPERATOR',
                isPositive: true,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSignalItem({
    required IconData icon,
    required String label,
    required String value,
    required bool isPositive,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 18,
            color: isPositive ? Colors.greenAccent : Colors.orangeAccent,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: AppTypography.bodySRegular.copyWith(color: AppColors.gray600),
                ),
                Text(
                  value,
                  style: AppTypography.bodySRegular.copyWith(
                    color: isPositive ? Colors.greenAccent : Colors.orangeAccent,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getTenureValue(dynamic tenure) {
    if (tenure == null) return 'UNKNOWN';
    if (tenure is int) {
      if (tenure > 365) return '> 1 YEAR';
      return '$tenure DAYS';
    }
    return tenure.toString();
  }
}
