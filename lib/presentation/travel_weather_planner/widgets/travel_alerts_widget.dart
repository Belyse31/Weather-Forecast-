import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class TravelAlertsWidget extends StatefulWidget {
  final List<Map<String, dynamic>> destinations;

  const TravelAlertsWidget({
    Key? key,
    required this.destinations,
  }) : super(key: key);

  @override
  State<TravelAlertsWidget> createState() => _TravelAlertsWidgetState();
}

class _TravelAlertsWidgetState extends State<TravelAlertsWidget> {
  bool _alertsEnabled = true;

  List<Map<String, dynamic>> _generateTravelAlerts() {
    List<Map<String, dynamic>> alerts = [];

    // Generate alerts based on destinations and weather conditions
    for (final destination in widget.destinations) {
      final precipitation = destination['precipitation'] as int;
      final temperature = destination['temperature'] as int;
      final destinationName = destination['destination'] as String;

      // Weather alerts
      if (precipitation > 70) {
        alerts.add({
          'id': 'weather_rain_${destinationName.hashCode}',
          'type': 'weather',
          'severity': 'high',
          'title': 'Heavy Rain Warning',
          'message':
              'Heavy rain expected in $destinationName. Consider indoor activities.',
          'destination': destinationName,
          'timestamp': DateTime.now().subtract(Duration(minutes: 15)),
          'icon': 'warning',
          'action': 'View Alternatives',
        });
      } else if (precipitation > 50) {
        alerts.add({
          'id': 'weather_light_rain_${destinationName.hashCode}',
          'type': 'weather',
          'severity': 'medium',
          'title': 'Rain Expected',
          'message':
              'Light rain forecasted in $destinationName. Pack an umbrella.',
          'destination': destinationName,
          'timestamp': DateTime.now().subtract(Duration(hours: 1)),
          'icon': 'umbrella',
          'action': 'Packing Tips',
        });
      }

      if (temperature > 30) {
        alerts.add({
          'id': 'weather_heat_${destinationName.hashCode}',
          'type': 'weather',
          'severity': 'medium',
          'title': 'High Temperature Alert',
          'message':
              'Hot weather expected in $destinationName. Stay hydrated and seek shade.',
          'destination': destinationName,
          'timestamp': DateTime.now().subtract(Duration(hours: 2)),
          'icon': 'thermostat',
          'action': 'Heat Safety Tips',
        });
      }

      if (temperature < 5) {
        alerts.add({
          'id': 'weather_cold_${destinationName.hashCode}',
          'type': 'weather',
          'severity': 'medium',
          'title': 'Cold Weather Alert',
          'message':
              'Freezing temperatures expected in $destinationName. Pack warm clothing.',
          'destination': destinationName,
          'timestamp': DateTime.now().subtract(Duration(hours: 3)),
          'icon': 'ac_unit',
          'action': 'Cold Weather Gear',
        });
      }

      // Travel disruption alerts (mock data)
      if (destinationName.contains('New York') ||
          destinationName.contains('London')) {
        alerts.add({
          'id': 'transport_delay_${destinationName.hashCode}',
          'type': 'transport',
          'severity': 'medium',
          'title': 'Flight Delays Possible',
          'message':
              'Weather conditions may cause flight delays to/from $destinationName.',
          'destination': destinationName,
          'timestamp': DateTime.now().subtract(Duration(minutes: 45)),
          'icon': 'flight_takeoff',
          'action': 'Check Flight Status',
        });
      }
    }

    // General travel alerts
    alerts.add({
      'id': 'general_travel_tip',
      'type': 'tip',
      'severity': 'low',
      'title': 'Travel Tip',
      'message':
          'Check local weather apps for real-time updates during your trip.',
      'destination': 'All destinations',
      'timestamp': DateTime.now().subtract(Duration(hours: 6)),
      'icon': 'lightbulb',
      'action': 'More Tips',
    });

    // Sort by severity and timestamp
    alerts.sort((a, b) {
      final severityOrder = {'high': 3, 'medium': 2, 'low': 1};
      final aOrder = severityOrder[a['severity']] ?? 0;
      final bOrder = severityOrder[b['severity']] ?? 0;
      if (aOrder != bOrder) {
        return bOrder.compareTo(aOrder);
      }
      return (b['timestamp'] as DateTime).compareTo(a['timestamp'] as DateTime);
    });

    return alerts;
  }

  Color _getSeverityColor(String severity) {
    switch (severity) {
      case 'high':
        return Colors.red;
      case 'medium':
        return Colors.orange;
      case 'low':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  String _getTimeAgo(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }

  void _handleAlertAction(Map<String, dynamic> alert) {
    final action = alert['action'] as String;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "$action feature coming soon!",
          style: AppTheme.lightTheme.snackBarTheme.contentTextStyle,
        ),
        backgroundColor: AppTheme.lightTheme.snackBarTheme.backgroundColor,
        behavior: AppTheme.lightTheme.snackBarTheme.behavior,
        shape: AppTheme.lightTheme.snackBarTheme.shape,
      ),
    );
  }

  void _dismissAlert(String alertId) {
    setState(() {
      // In a real app, this would remove the alert from the list
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "Alert dismissed",
          style: AppTheme.lightTheme.snackBarTheme.contentTextStyle,
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final alerts = _generateTravelAlerts();

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Travel Alerts",
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Row(
                children: [
                  Text(
                    "Alerts",
                    style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                      color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  SizedBox(width: 2.w),
                  Switch(
                    value: _alertsEnabled,
                    onChanged: (value) {
                      setState(() {
                        _alertsEnabled = value;
                      });
                    },
                    activeColor: AppTheme.lightTheme.primaryColor,
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 2.h),
          if (!_alertsEnabled)
            Container(
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.surfaceContainerHighest
                    .withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppTheme.lightTheme.colorScheme.outline
                      .withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                children: [
                  CustomIconWidget(
                    iconName: 'notifications_off',
                    color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                    size: 10.w,
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    "Travel Alerts Disabled",
                    style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                      color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 1.h),
                  Text(
                    "Enable alerts to receive real-time weather and travel updates",
                    style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                      color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            )
          else if (alerts.isEmpty)
            Container(
              padding: EdgeInsets.all(8.w),
              child: Column(
                children: [
                  CustomIconWidget(
                    iconName: 'check_circle',
                    color: Colors.green,
                    size: 15.w,
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    "No Active Alerts",
                    style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                      color: Colors.green,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 1.h),
                  Text(
                    "All your destinations have favorable conditions",
                    style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                      color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            )
          else ...[
            // Alert Statistics
            Container(
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.cardColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppTheme.lightTheme.colorScheme.outline
                      .withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _buildAlertStat(
                      "High Priority",
                      alerts
                          .where((a) => a['severity'] == 'high')
                          .length
                          .toString(),
                      Colors.red,
                    ),
                  ),
                  Expanded(
                    child: _buildAlertStat(
                      "Medium Priority",
                      alerts
                          .where((a) => a['severity'] == 'medium')
                          .length
                          .toString(),
                      Colors.orange,
                    ),
                  ),
                  Expanded(
                    child: _buildAlertStat(
                      "Information",
                      alerts
                          .where((a) => a['severity'] == 'low')
                          .length
                          .toString(),
                      Colors.blue,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 3.h),

            // Alert List
            ...alerts
                .map((alert) => Container(
                      margin: EdgeInsets.only(bottom: 2.h),
                      decoration: BoxDecoration(
                        color: AppTheme.lightTheme.cardColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _getSeverityColor(alert['severity'])
                              .withValues(alpha: 0.3),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: _getSeverityColor(alert['severity'])
                                .withValues(alpha: 0.05),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          // Alert Header
                          Container(
                            padding: EdgeInsets.all(4.w),
                            decoration: BoxDecoration(
                              color: _getSeverityColor(alert['severity'])
                                  .withValues(alpha: 0.1),
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(12),
                                topRight: Radius.circular(12),
                              ),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  padding: EdgeInsets.all(2.w),
                                  decoration: BoxDecoration(
                                    color: _getSeverityColor(alert['severity']),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: CustomIconWidget(
                                    iconName: alert['icon'],
                                    color: Colors.white,
                                    size: 5.w,
                                  ),
                                ),
                                SizedBox(width: 3.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        alert['title'],
                                        style: AppTheme
                                            .lightTheme.textTheme.titleSmall
                                            ?.copyWith(
                                          fontWeight: FontWeight.w600,
                                          color: _getSeverityColor(
                                              alert['severity']),
                                        ),
                                      ),
                                      SizedBox(height: 0.5.h),
                                      Text(
                                        alert['destination'],
                                        style: AppTheme
                                            .lightTheme.textTheme.bodySmall
                                            ?.copyWith(
                                          color: AppTheme.lightTheme.colorScheme
                                              .onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      _getTimeAgo(alert['timestamp']),
                                      style: AppTheme
                                          .lightTheme.textTheme.bodySmall
                                          ?.copyWith(
                                        color: AppTheme.lightTheme.colorScheme
                                            .onSurfaceVariant,
                                        fontSize: 9.sp,
                                      ),
                                    ),
                                    SizedBox(height: 1.h),
                                    InkWell(
                                      onTap: () => _dismissAlert(alert['id']),
                                      borderRadius: BorderRadius.circular(4),
                                      child: Padding(
                                        padding: EdgeInsets.all(1.w),
                                        child: CustomIconWidget(
                                          iconName: 'close',
                                          color: AppTheme.lightTheme.colorScheme
                                              .onSurfaceVariant,
                                          size: 4.w,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          // Alert Content
                          Padding(
                            padding: EdgeInsets.all(4.w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  alert['message'],
                                  style: AppTheme
                                      .lightTheme.textTheme.bodyMedium
                                      ?.copyWith(
                                    color: AppTheme
                                        .lightTheme.colorScheme.onSurface,
                                  ),
                                ),
                                SizedBox(height: 2.h),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    InkWell(
                                      onTap: () => _handleAlertAction(alert),
                                      borderRadius: BorderRadius.circular(20),
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 4.w,
                                          vertical: 1.5.h,
                                        ),
                                        decoration: BoxDecoration(
                                          color: _getSeverityColor(
                                                  alert['severity'])
                                              .withValues(alpha: 0.1),
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          border: Border.all(
                                            color: _getSeverityColor(
                                                    alert['severity'])
                                                .withValues(alpha: 0.3),
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              alert['action'],
                                              style: AppTheme.lightTheme
                                                  .textTheme.bodySmall
                                                  ?.copyWith(
                                                color: _getSeverityColor(
                                                    alert['severity']),
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            SizedBox(width: 1.w),
                                            CustomIconWidget(
                                              iconName: 'arrow_forward',
                                              color: _getSeverityColor(
                                                  alert['severity']),
                                              size: 4.w,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ))
                .toList(),

            // Auto-Refresh Notice
            Container(
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.secondary
                    .withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: AppTheme.lightTheme.colorScheme.secondary
                      .withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                children: [
                  CustomIconWidget(
                    iconName: 'update',
                    color: AppTheme.lightTheme.colorScheme.secondary,
                    size: 4.w,
                  ),
                  SizedBox(width: 2.w),
                  Text(
                    "Alerts update automatically every 15 minutes",
                    style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                      color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildAlertStat(String label, String count, Color color) {
    return Column(
      children: [
        Text(
          count,
          style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
            color: color,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 0.5.h),
        Text(
          label,
          style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
            color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
