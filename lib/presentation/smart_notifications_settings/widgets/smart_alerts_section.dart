import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class SmartAlertsSection extends StatefulWidget {
  final bool weatherChangeWarnings;
  final bool morningWeatherSummary;
  final bool eveningForecastNotifications;
  final bool severeWeatherAlerts;
  final TimeOfDay morningTime;
  final TimeOfDay eveningTime;
  final Function(bool) onWeatherChangeWarningsChanged;
  final Function(bool) onMorningWeatherSummaryChanged;
  final Function(bool) onEveningForecastNotificationsChanged;
  final Function(bool) onSevereWeatherAlertsChanged;
  final Function(TimeOfDay) onMorningTimeChanged;
  final Function(TimeOfDay) onEveningTimeChanged;

  const SmartAlertsSection({
    super.key,
    required this.weatherChangeWarnings,
    required this.morningWeatherSummary,
    required this.eveningForecastNotifications,
    required this.severeWeatherAlerts,
    required this.morningTime,
    required this.eveningTime,
    required this.onWeatherChangeWarningsChanged,
    required this.onMorningWeatherSummaryChanged,
    required this.onEveningForecastNotificationsChanged,
    required this.onSevereWeatherAlertsChanged,
    required this.onMorningTimeChanged,
    required this.onEveningTimeChanged,
  });

  @override
  State<SmartAlertsSection> createState() => _SmartAlertsSectionState();
}

class _SmartAlertsSectionState extends State<SmartAlertsSection> {
  Future<void> _selectTime(BuildContext context, TimeOfDay initialTime,
      Function(TimeOfDay) onTimeChanged) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: initialTime,
    );
    if (picked != null && picked != initialTime) {
      onTimeChanged(picked);
    }
  }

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
            'Smart Alerts',
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2.h),
          _buildSwitchTile(
            title: '30-Minute Weather Change Warnings',
            subtitle: 'Get notified before weather conditions change',
            value: widget.weatherChangeWarnings,
            onChanged: widget.onWeatherChangeWarningsChanged,
          ),
          SizedBox(height: 1.h),
          _buildTimeSwitchTile(
            title: 'Morning Weather Summary',
            subtitle: 'Daily weather overview',
            value: widget.morningWeatherSummary,
            time: widget.morningTime,
            onSwitchChanged: widget.onMorningWeatherSummaryChanged,
            onTimeChanged: widget.onMorningTimeChanged,
          ),
          SizedBox(height: 1.h),
          _buildTimeSwitchTile(
            title: 'Evening Forecast Notifications',
            subtitle: 'Tomorrow\'s weather preview',
            value: widget.eveningForecastNotifications,
            time: widget.eveningTime,
            onSwitchChanged: widget.onEveningForecastNotificationsChanged,
            onTimeChanged: widget.onEveningTimeChanged,
          ),
          SizedBox(height: 1.h),
          _buildSwitchTile(
            title: 'Severe Weather Emergency Alerts',
            subtitle: 'Critical weather warnings and safety alerts',
            value: widget.severeWeatherAlerts,
            onChanged: widget.onSevereWeatherAlertsChanged,
          ),
        ],
      ),
    );
  }

  Widget _buildSwitchTile({
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 1.h),
      child: Row(
        children: [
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

  Widget _buildTimeSwitchTile({
    required String title,
    required String subtitle,
    required bool value,
    required TimeOfDay time,
    required Function(bool) onSwitchChanged,
    required Function(TimeOfDay) onTimeChanged,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 1.h),
      child: Column(
        children: [
          Row(
            children: [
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
                onChanged: onSwitchChanged,
                activeColor: AppTheme.lightTheme.colorScheme.primary,
              ),
            ],
          ),
          value
              ? Container(
                  margin: EdgeInsets.only(top: 1.h),
                  child: Row(
                    children: [
                      SizedBox(width: 4.w),
                      CustomIconWidget(
                        iconName: 'access_time',
                        color: AppTheme.lightTheme.colorScheme.primary,
                        size: 20,
                      ),
                      SizedBox(width: 2.w),
                      Text(
                        'Time: ',
                        style: AppTheme.lightTheme.textTheme.bodyMedium,
                      ),
                      GestureDetector(
                        onTap: () => _selectTime(context, time, onTimeChanged),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 3.w, vertical: 1.h),
                          decoration: BoxDecoration(
                            color: AppTheme
                                .lightTheme.colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            time.format(context),
                            style: AppTheme.lightTheme.textTheme.bodyMedium
                                ?.copyWith(
                              color: AppTheme.lightTheme.colorScheme.primary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              : const SizedBox.shrink(),
        ],
      ),
    );
  }
}
