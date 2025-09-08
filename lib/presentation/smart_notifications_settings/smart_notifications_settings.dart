import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/delivery_method_section.dart';
import './widgets/permission_status_section.dart';
import './widgets/smart_alerts_section.dart';
import './widgets/user_type_settings_section.dart';

class SmartNotificationsSettings extends StatefulWidget {
  const SmartNotificationsSettings({super.key});

  @override
  State<SmartNotificationsSettings> createState() =>
      _SmartNotificationsSettingsState();
}

class _SmartNotificationsSettingsState
    extends State<SmartNotificationsSettings> {
  // Smart Alerts Settings
  bool _weatherChangeWarnings = true;
  bool _morningWeatherSummary = true;
  bool _eveningForecastNotifications = true;
  bool _severeWeatherAlerts = true;
  TimeOfDay _morningTime = const TimeOfDay(hour: 7, minute: 0);
  TimeOfDay _eveningTime = const TimeOfDay(hour: 18, minute: 0);

  // User Type Settings
  bool _farmerAlerts = false;
  bool _studentParentAlerts = false;
  bool _travelerAlerts = true;

  // Farmer notification types
  Map<String, bool> _farmerNotificationTypes = {
    'rainfall': true,
    'soil_moisture': true,
    'frost': true,
    'planting': false,
  };

  // Student notification types
  Map<String, bool> _studentNotificationTypes = {
    'school_closure': true,
    'safety': true,
    'transport': false,
  };

  // Traveler notification types
  Map<String, bool> _travelerNotificationTypes = {
    'destination': true,
    'flight_delays': true,
    'recommendations': false,
  };

  // Delivery Method Settings
  bool _pushNotifications = true;
  bool _emailSummaries = false;
  bool _smsAlerts = true;

  // Permission Status
  bool _notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SmartAlertsSection(
              weatherChangeWarnings: _weatherChangeWarnings,
              morningWeatherSummary: _morningWeatherSummary,
              eveningForecastNotifications: _eveningForecastNotifications,
              severeWeatherAlerts: _severeWeatherAlerts,
              morningTime: _morningTime,
              eveningTime: _eveningTime,
              onWeatherChangeWarningsChanged: (value) {
                setState(() {
                  _weatherChangeWarnings = value;
                });
                _showSaveConfirmation();
              },
              onMorningWeatherSummaryChanged: (value) {
                setState(() {
                  _morningWeatherSummary = value;
                });
                _showSaveConfirmation();
              },
              onEveningForecastNotificationsChanged: (value) {
                setState(() {
                  _eveningForecastNotifications = value;
                });
                _showSaveConfirmation();
              },
              onSevereWeatherAlertsChanged: (value) {
                setState(() {
                  _severeWeatherAlerts = value;
                });
                _showSaveConfirmation();
              },
              onMorningTimeChanged: (time) {
                setState(() {
                  _morningTime = time;
                });
                _showSaveConfirmation();
              },
              onEveningTimeChanged: (time) {
                setState(() {
                  _eveningTime = time;
                });
                _showSaveConfirmation();
              },
            ),
            UserTypeSettingsSection(
              farmerAlerts: _farmerAlerts,
              studentParentAlerts: _studentParentAlerts,
              travelerAlerts: _travelerAlerts,
              farmerNotificationTypes: _farmerNotificationTypes,
              studentNotificationTypes: _studentNotificationTypes,
              travelerNotificationTypes: _travelerNotificationTypes,
              onFarmerAlertsChanged: (value) {
                setState(() {
                  _farmerAlerts = value;
                });
                _showSaveConfirmation();
              },
              onStudentParentAlertsChanged: (value) {
                setState(() {
                  _studentParentAlerts = value;
                });
                _showSaveConfirmation();
              },
              onTravelerAlertsChanged: (value) {
                setState(() {
                  _travelerAlerts = value;
                });
                _showSaveConfirmation();
              },
              onFarmerNotificationTypeChanged: (type, value) {
                setState(() {
                  _farmerNotificationTypes[type] = value;
                });
                _showSaveConfirmation();
              },
              onStudentNotificationTypeChanged: (type, value) {
                setState(() {
                  _studentNotificationTypes[type] = value;
                });
                _showSaveConfirmation();
              },
              onTravelerNotificationTypeChanged: (type, value) {
                setState(() {
                  _travelerNotificationTypes[type] = value;
                });
                _showSaveConfirmation();
              },
            ),
            DeliveryMethodSection(
              pushNotifications: _pushNotifications,
              emailSummaries: _emailSummaries,
              smsAlerts: _smsAlerts,
              onPushNotificationsChanged: (value) {
                setState(() {
                  _pushNotifications = value;
                });
                _showSaveConfirmation();
              },
              onEmailSummariesChanged: (value) {
                setState(() {
                  _emailSummaries = value;
                });
                _showSaveConfirmation();
              },
              onSmsAlertsChanged: (value) {
                setState(() {
                  _smsAlerts = value;
                });
                _showSaveConfirmation();
              },
            ),
            PermissionStatusSection(
              notificationsEnabled: _notificationsEnabled,
              onOpenSettings: _openDeviceSettings,
              onTestNotification: _sendTestNotification,
            ),
            SizedBox(height: 4.h),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      elevation: 0,
      leading: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: CustomIconWidget(
          iconName: 'arrow_back',
          color: AppTheme.lightTheme.colorScheme.onSurface,
          size: 24,
        ),
      ),
      title: Text(
        'Notifications',
        style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saveSettings,
          child: Text(
            'Done',
            style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
              color: AppTheme.lightTheme.colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        SizedBox(width: 2.w),
      ],
    );
  }

  void _saveSettings() {
    // Simulate saving settings
    Fluttertoast.showToast(
      msg: "Notification settings saved successfully",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppTheme.lightTheme.colorScheme.tertiary,
      textColor: Colors.white,
      fontSize: 14.sp,
    );
    Navigator.pop(context);
  }

  void _showSaveConfirmation() {
    // Auto-save indication
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Settings updated',
          style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
            color: Colors.white,
          ),
        ),
        duration: const Duration(milliseconds: 1000),
        backgroundColor: AppTheme.lightTheme.colorScheme.primary,
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.all(4.w),
      ),
    );
  }

  void _openDeviceSettings() {
    // Simulate opening device settings
    Fluttertoast.showToast(
      msg: "Opening device notification settings...",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppTheme.lightTheme.colorScheme.primary,
      textColor: Colors.white,
      fontSize: 14.sp,
    );
  }

  void _sendTestNotification() {
    // Simulate sending test notification
    Fluttertoast.showToast(
      msg: "Test notification sent! Check your notifications.",
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppTheme.lightTheme.colorScheme.tertiary,
      textColor: Colors.white,
      fontSize: 14.sp,
    );
  }
}
