import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class DeliveryMethodSection extends StatefulWidget {
  final bool pushNotifications;
  final bool emailSummaries;
  final bool smsAlerts;
  final Function(bool) onPushNotificationsChanged;
  final Function(bool) onEmailSummariesChanged;
  final Function(bool) onSmsAlertsChanged;

  const DeliveryMethodSection({
    super.key,
    required this.pushNotifications,
    required this.emailSummaries,
    required this.smsAlerts,
    required this.onPushNotificationsChanged,
    required this.onEmailSummariesChanged,
    required this.onSmsAlertsChanged,
  });

  @override
  State<DeliveryMethodSection> createState() => _DeliveryMethodSectionState();
}

class _DeliveryMethodSectionState extends State<DeliveryMethodSection> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppTheme.lightTheme.colorScheme.shadow,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Delivery Method',
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2.h),
          _buildDeliveryMethodTile(
            icon: 'notifications',
            title: 'Push Notifications',
            subtitle: 'Instant alerts on your device',
            value: widget.pushNotifications,
            onChanged: widget.onPushNotificationsChanged,
          ),
          SizedBox(height: 1.h),
          _buildDeliveryMethodTile(
            icon: 'email',
            title: 'Email Summaries',
            subtitle: 'Daily weather summaries via email',
            value: widget.emailSummaries,
            onChanged: widget.onEmailSummariesChanged,
          ),
          SizedBox(height: 1.h),
          _buildDeliveryMethodTile(
            icon: 'sms',
            title: 'SMS Alerts',
            subtitle: 'Critical weather alerts via text message',
            value: widget.smsAlerts,
            onChanged: widget.onSmsAlertsChanged,
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryMethodTile({
    required String icon,
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 1.h),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(2.w),
            decoration: BoxDecoration(
              color: value
                  ? AppTheme.lightTheme.colorScheme.primaryContainer
                  : AppTheme.lightTheme.colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(8),
            ),
            child: CustomIconWidget(
              iconName: icon,
              color: value
                  ? AppTheme.lightTheme.colorScheme.primary
                  : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              size: 20,
            ),
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 0.5.h),
                Text(
                  subtitle,
                  style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppTheme.lightTheme.colorScheme.primary,
          ),
        ],
      ),
    );
  }
}
