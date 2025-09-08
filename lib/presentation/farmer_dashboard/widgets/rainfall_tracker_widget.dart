import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class RainfallTrackerWidget extends StatelessWidget {
  final Map<String, dynamic> rainfallData;

  const RainfallTrackerWidget({
    Key? key,
    required this.rainfallData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final recent = rainfallData["recent"] as double;
    final sevenDay = rainfallData["sevenDay"] as double;
    final monthlyAverage = rainfallData["monthlyAverage"] as double;
    final seasonalAverage = rainfallData["seasonalAverage"] as double;
    final status = rainfallData["status"] as String;
    final deficitAmount = rainfallData["deficitAmount"] as double;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppTheme.lightTheme.colorScheme.shadow,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Rainfall Tracker',
                style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
                decoration: BoxDecoration(
                  color: _getStatusColor(status).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomIconWidget(
                      iconName:
                          status == 'deficit' ? 'trending_down' : 'trending_up',
                      color: _getStatusColor(status),
                      size: 3.w,
                    ),
                    SizedBox(width: 1.w),
                    Text(
                      '${deficitAmount}" ${status.toUpperCase()}',
                      style: AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
                        color: _getStatusColor(status),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 3.h),
          Row(
            children: [
              Expanded(
                child: _buildRainfallStat(
                  'Recent',
                  '${recent}"',
                  'Last 24 hours',
                  const Color(0xFF3B82F6), // Blue
                ),
              ),
              Expanded(
                child: _buildRainfallStat(
                  '7-Day Total',
                  '${sevenDay}"',
                  'This week',
                  const Color(0xFF10B981), // Green
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          Row(
            children: [
              Expanded(
                child: _buildRainfallStat(
                  'Monthly Avg',
                  '${monthlyAverage}"',
                  'Historical',
                  const Color(0xFF8B5CF6), // Purple
                ),
              ),
              Expanded(
                child: _buildRainfallStat(
                  'Seasonal Avg',
                  '${seasonalAverage}"',
                  'Historical',
                  const Color(0xFFF59E0B), // Amber
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          Container(
            padding: EdgeInsets.all(3.w),
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.primaryColor.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: AppTheme.lightTheme.primaryColor.withValues(alpha: 0.2),
              ),
            ),
            child: Row(
              children: [
                CustomIconWidget(
                  iconName: 'info',
                  color: AppTheme.lightTheme.primaryColor,
                  size: 5.w,
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Text(
                    status == 'deficit'
                        ? 'Consider irrigation scheduling. Soil moisture may drop below optimal levels.'
                        : 'Rainfall levels are adequate. Monitor for potential runoff.',
                    style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                      color: AppTheme.lightTheme.primaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRainfallStat(
      String title, String value, String subtitle, Color color) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 1.w),
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: color.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 0.5.h),
          Text(
            value,
            style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 0.5.h),
          Text(
            subtitle,
            style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'deficit':
        return AppTheme.lightTheme.colorScheme.error;
      case 'surplus':
        return const Color(0xFF10B981); // Green
      case 'normal':
      default:
        return AppTheme.lightTheme.primaryColor;
    }
  }
}
