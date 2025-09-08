import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class PermissionStatusSection extends StatefulWidget {
  final bool notificationsEnabled;
  final VoidCallback onOpenSettings;
  final VoidCallback onTestNotification;

  const PermissionStatusSection({
    super.key,
    required this.notificationsEnabled,
    required this.onOpenSettings,
    required this.onTestNotification,
  });

  @override
  State<PermissionStatusSection> createState() =>
      _PermissionStatusSectionState();
}

class _PermissionStatusSectionState extends State<PermissionStatusSection> {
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
            'Notification Status',
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2.h),
          _buildPermissionStatus(),
          SizedBox(height: 2.h),
          _buildTestNotificationButton(),
        ],
      ),
    );
  }

  Widget _buildPermissionStatus() {
    return Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: widget.notificationsEnabled
            ? AppTheme.lightTheme.colorScheme.tertiaryContainer
            : AppTheme.lightTheme.colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          CustomIconWidget(
            iconName: widget.notificationsEnabled ? 'check_circle' : 'error',
            color: widget.notificationsEnabled
                ? AppTheme.lightTheme.colorScheme.tertiary
                : AppTheme.lightTheme.colorScheme.error,
            size: 24,
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.notificationsEnabled
                      ? 'Notifications Enabled'
                      : 'Notifications Disabled',
                  style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: widget.notificationsEnabled
                        ? AppTheme.lightTheme.colorScheme.tertiary
                        : AppTheme.lightTheme.colorScheme.error,
                  ),
                ),
                SizedBox(height: 0.5.h),
                Text(
                  widget.notificationsEnabled
                      ? 'You will receive weather notifications'
                      : 'Enable notifications in device settings to receive alerts',
                  style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                    color: widget.notificationsEnabled
                        ? AppTheme.lightTheme.colorScheme.tertiary
                            .withValues(alpha: 0.8)
                        : AppTheme.lightTheme.colorScheme.error
                            .withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ),
          widget.notificationsEnabled
              ? const SizedBox.shrink()
              : TextButton(
                  onPressed: widget.onOpenSettings,
                  child: Text(
                    'Open Settings',
                    style: AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
                      color: AppTheme.lightTheme.colorScheme.error,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
        ],
      ),
    );
  }

  Widget _buildTestNotificationButton() {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed:
            widget.notificationsEnabled ? widget.onTestNotification : null,
        icon: CustomIconWidget(
          iconName: 'send',
          color: widget.notificationsEnabled
              ? AppTheme.lightTheme.colorScheme.primary
              : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
          size: 20,
        ),
        label: Text(
          'Send Test Notification',
          style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
            color: widget.notificationsEnabled
                ? AppTheme.lightTheme.colorScheme.primary
                : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
          ),
        ),
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 1.5.h),
          side: BorderSide(
            color: widget.notificationsEnabled
                ? AppTheme.lightTheme.colorScheme.primary
                : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
