import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class SmartNotificationBanner extends StatelessWidget {
  final Map<String, dynamic>? notificationData;
  final VoidCallback? onDismiss;

  const SmartNotificationBanner({
    Key? key,
    this.notificationData,
    this.onDismiss,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (notificationData == null) return const SizedBox.shrink();

    final type = notificationData!["type"] as String? ?? "info";
    final message = notificationData!["message"] as String? ?? "";
    final timeLeft = notificationData!["timeLeft"] as String? ?? "";

    Color backgroundColor;
    Color textColor;
    String iconName;

    switch (type) {
      case "warning":
        backgroundColor =
            AppTheme.lightTheme.colorScheme.error.withValues(alpha: 0.1);
        textColor = AppTheme.lightTheme.colorScheme.error;
        iconName = 'warning';
        break;
      case "rain":
        backgroundColor =
            AppTheme.lightTheme.primaryColor.withValues(alpha: 0.1);
        textColor = AppTheme.lightTheme.primaryColor;
        iconName = 'grain';
        break;
      case "temperature":
        backgroundColor =
            AppTheme.lightTheme.colorScheme.secondary.withValues(alpha: 0.1);
        textColor = AppTheme.lightTheme.colorScheme.secondary;
        iconName = 'thermostat';
        break;
      default:
        backgroundColor =
            AppTheme.lightTheme.colorScheme.tertiary.withValues(alpha: 0.1);
        textColor = AppTheme.lightTheme.colorScheme.tertiary;
        iconName = 'info';
    }

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: textColor.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(2.w),
            decoration: BoxDecoration(
              color: textColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: CustomIconWidget(
              iconName: iconName,
              color: Colors.white,
              size: 5.w,
            ),
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  message,
                  style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                ),
                timeLeft.isNotEmpty
                    ? SizedBox(height: 0.5.h)
                    : const SizedBox.shrink(),
                timeLeft.isNotEmpty
                    ? Text(
                        "Expected in $timeLeft",
                        style:
                            AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                          color:
                              AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                        ),
                      )
                    : const SizedBox.shrink(),
              ],
            ),
          ),
          onDismiss != null
              ? InkWell(
                  onTap: onDismiss,
                  borderRadius: BorderRadius.circular(20),
                  child: Padding(
                    padding: EdgeInsets.all(1.w),
                    child: CustomIconWidget(
                      iconName: 'close',
                      color: textColor,
                      size: 5.w,
                    ),
                  ),
                )
              : const SizedBox.shrink(),
        ],
      ),
    );
  }
}
