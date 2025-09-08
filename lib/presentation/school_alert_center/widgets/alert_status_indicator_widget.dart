import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class AlertStatusIndicatorWidget extends StatelessWidget {
  final Map<String, dynamic> alertStatus;
  final String district;

  const AlertStatusIndicatorWidget({
    Key? key,
    required this.alertStatus,
    required this.district,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final status = alertStatus["status"] as String;
    final statusMessage = alertStatus["statusMessage"] as String;
    final lastUpdated = alertStatus["lastUpdated"] as String;
    final nextUpdate = alertStatus["nextUpdate"] as String;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: _getStatusColor(status).withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _getStatusColor(status).withValues(alpha: 0.5),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: _getStatusColor(status).withValues(alpha: 0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Status Indicator Circle
          Container(
            width: 25.w,
            height: 25.w,
            decoration: BoxDecoration(
              color: _getStatusColor(status),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: _getStatusColor(status).withValues(alpha: 0.3),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomIconWidget(
                  iconName: _getStatusIcon(status),
                  color: Colors.white,
                  size: 8.w,
                ),
                SizedBox(height: 1.h),
                Text(
                  _getStatusLabel(status),
                  style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 3.h),
          // District Name
          Text(
            district,
            style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: _getStatusColor(status),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 1.h),
          // Status Message
          Text(
            statusMessage,
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: _getStatusColor(status),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 2.h),
          // Update Information
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(3.w),
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.cardColor,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: AppTheme.lightTheme.colorScheme.outline
                    .withValues(alpha: 0.3),
              ),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Last Updated',
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      lastUpdated,
                      style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 1.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Next Update',
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    Text(
                      nextUpdate,
                      style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppTheme.lightTheme.primaryColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 2.h),
          // Action Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: CustomIconWidget(
                iconName: 'refresh',
                color: Colors.white,
                size: 4.w,
              ),
              label: Text('Check for Updates'),
              style: ElevatedButton.styleFrom(
                backgroundColor: _getStatusColor(status),
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 2.h),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'closure':
        return AppTheme.lightTheme.colorScheme.error;
      case 'watch':
        return const Color(0xFFF59E0B); // Amber
      case 'normal':
      default:
        return const Color(0xFF10B981); // Green
    }
  }

  String _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'closure':
        return 'close';
      case 'watch':
        return 'warning';
      case 'normal':
      default:
        return 'check_circle';
    }
  }

  String _getStatusLabel(String status) {
    switch (status.toLowerCase()) {
      case 'closure':
        return 'CLOSED';
      case 'watch':
        return 'WATCH';
      case 'normal':
      default:
        return 'OPEN';
    }
  }
}
