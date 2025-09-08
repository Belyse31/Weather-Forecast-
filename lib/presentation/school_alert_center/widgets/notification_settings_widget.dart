import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class NotificationSettingsWidget extends StatefulWidget {
  const NotificationSettingsWidget({Key? key}) : super(key: key);

  @override
  State<NotificationSettingsWidget> createState() =>
      _NotificationSettingsWidgetState();
}

class _NotificationSettingsWidgetState
    extends State<NotificationSettingsWidget> {
  bool _pushNotifications = true;
  bool _emailAlerts = true;
  bool _smsAlerts = false;
  String _notificationTiming = 'immediate';
  bool _closureAlerts = true;
  bool _delayAlerts = true;
  bool _watchAlerts = false;
  bool _earlyDismissalAlerts = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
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
            children: [
              CustomIconWidget(
                iconName: 'notifications_active',
                color: AppTheme.lightTheme.primaryColor,
                size: 5.w,
              ),
              SizedBox(width: 2.w),
              Text(
                'Notification Settings',
                style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 3.h),
          // Delivery Methods
          Text(
            'Delivery Methods',
            style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          _buildSwitchTile(
            title: 'Push Notifications',
            subtitle: 'Instant alerts on your device',
            value: _pushNotifications,
            onChanged: (value) => setState(() => _pushNotifications = value),
            icon: 'notifications',
          ),
          _buildSwitchTile(
            title: 'Email Alerts',
            subtitle: 'Detailed alerts sent to your email',
            value: _emailAlerts,
            onChanged: (value) => setState(() => _emailAlerts = value),
            icon: 'email',
          ),
          _buildSwitchTile(
            title: 'SMS Alerts',
            subtitle: 'Text message notifications',
            value: _smsAlerts,
            onChanged: (value) => setState(() => _smsAlerts = value),
            icon: 'sms',
          ),
          SizedBox(height: 2.h),
          // Timing Preferences
          Text(
            'Notification Timing',
            style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 3.w),
            decoration: BoxDecoration(
              border: Border.all(
                color: AppTheme.lightTheme.colorScheme.outline,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _notificationTiming,
                isExpanded: true,
                items: const [
                  DropdownMenuItem(
                      value: 'immediate', child: Text('Immediate')),
                  DropdownMenuItem(
                      value: '15min', child: Text('15 minutes before events')),
                  DropdownMenuItem(
                      value: '30min', child: Text('30 minutes before events')),
                  DropdownMenuItem(
                      value: '1hour', child: Text('1 hour before events')),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _notificationTiming = value);
                  }
                },
              ),
            ),
          ),
          SizedBox(height: 2.h),
          // Alert Types
          Text(
            'Alert Types',
            style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          _buildSwitchTile(
            title: 'School Closures',
            subtitle: 'Full day school closures',
            value: _closureAlerts,
            onChanged: (value) => setState(() => _closureAlerts = value),
            icon: 'close',
            iconColor: AppTheme.lightTheme.colorScheme.error,
          ),
          _buildSwitchTile(
            title: 'Delays',
            subtitle: 'Late start notifications',
            value: _delayAlerts,
            onChanged: (value) => setState(() => _delayAlerts = value),
            icon: 'schedule',
            iconColor: const Color(0xFFF59E0B), // Amber
          ),
          _buildSwitchTile(
            title: 'Weather Watches',
            subtitle: 'Potential weather-related impacts',
            value: _watchAlerts,
            onChanged: (value) => setState(() => _watchAlerts = value),
            icon: 'visibility',
            iconColor: AppTheme.lightTheme.primaryColor,
          ),
          _buildSwitchTile(
            title: 'Early Dismissal',
            subtitle: 'Early release notifications',
            value: _earlyDismissalAlerts,
            onChanged: (value) => setState(() => _earlyDismissalAlerts = value),
            icon: 'directions_run',
            iconColor: const Color(0xFF8B5CF6), // Purple
          ),
          SizedBox(height: 2.h),
          // Test Notification Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Test notification sent!'),
                    backgroundColor: const Color(0xFF10B981),
                  ),
                );
              },
              icon: CustomIconWidget(
                iconName: 'send',
                color: Colors.white,
                size: 4.w,
              ),
              label: Text('Send Test Notification'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.lightTheme.primaryColor,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 2.h),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSwitchTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    required String icon,
    Color? iconColor,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 1.h),
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: value
            ? AppTheme.lightTheme.primaryColor.withValues(alpha: 0.05)
            : AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: value
              ? AppTheme.lightTheme.primaryColor.withValues(alpha: 0.2)
              : AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          CustomIconWidget(
            iconName: icon,
            color: iconColor ??
                (value
                    ? AppTheme.lightTheme.primaryColor
                    : AppTheme.lightTheme.colorScheme.onSurfaceVariant),
            size: 5.w,
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: value
                        ? AppTheme.lightTheme.primaryColor
                        : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                  ),
                ),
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
            activeColor: iconColor ?? AppTheme.lightTheme.primaryColor,
          ),
        ],
      ),
    );
  }
}
