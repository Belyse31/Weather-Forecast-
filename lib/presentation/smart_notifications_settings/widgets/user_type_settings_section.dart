import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class UserTypeSettingsSection extends StatefulWidget {
  final bool farmerAlerts;
  final bool studentParentAlerts;
  final bool travelerAlerts;
  final Map<String, bool> farmerNotificationTypes;
  final Map<String, bool> studentNotificationTypes;
  final Map<String, bool> travelerNotificationTypes;
  final Function(bool) onFarmerAlertsChanged;
  final Function(bool) onStudentParentAlertsChanged;
  final Function(bool) onTravelerAlertsChanged;
  final Function(String, bool) onFarmerNotificationTypeChanged;
  final Function(String, bool) onStudentNotificationTypeChanged;
  final Function(String, bool) onTravelerNotificationTypeChanged;

  const UserTypeSettingsSection({
    super.key,
    required this.farmerAlerts,
    required this.studentParentAlerts,
    required this.travelerAlerts,
    required this.farmerNotificationTypes,
    required this.studentNotificationTypes,
    required this.travelerNotificationTypes,
    required this.onFarmerAlertsChanged,
    required this.onStudentParentAlertsChanged,
    required this.onTravelerAlertsChanged,
    required this.onFarmerNotificationTypeChanged,
    required this.onStudentNotificationTypeChanged,
    required this.onTravelerNotificationTypeChanged,
  });

  @override
  State<UserTypeSettingsSection> createState() =>
      _UserTypeSettingsSectionState();
}

class _UserTypeSettingsSectionState extends State<UserTypeSettingsSection> {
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
            'User Type Settings',
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2.h),
          _buildExpandableSection(
            title: 'Farmer Alerts',
            subtitle: 'Agricultural weather notifications',
            icon: 'agriculture',
            isExpanded: widget.farmerAlerts,
            onExpandChanged: widget.onFarmerAlertsChanged,
            children: [
              _buildSubNotificationTile(
                'Rainfall Tracking',
                'Get notified about precipitation levels',
                widget.farmerNotificationTypes['rainfall'] ?? false,
                (value) =>
                    widget.onFarmerNotificationTypeChanged('rainfall', value),
              ),
              _buildSubNotificationTile(
                'Soil Moisture Alerts',
                'Monitor soil moisture conditions',
                widget.farmerNotificationTypes['soil_moisture'] ?? false,
                (value) => widget.onFarmerNotificationTypeChanged(
                    'soil_moisture', value),
              ),
              _buildSubNotificationTile(
                'Frost Warnings',
                'Critical frost alerts for crop protection',
                widget.farmerNotificationTypes['frost'] ?? false,
                (value) =>
                    widget.onFarmerNotificationTypeChanged('frost', value),
              ),
              _buildSubNotificationTile(
                'Planting Season Recommendations',
                'Optimal planting time notifications',
                widget.farmerNotificationTypes['planting'] ?? false,
                (value) =>
                    widget.onFarmerNotificationTypeChanged('planting', value),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          _buildExpandableSection(
            title: 'Student/Parent Alerts',
            subtitle: 'School-related weather notifications',
            icon: 'school',
            isExpanded: widget.studentParentAlerts,
            onExpandChanged: widget.onStudentParentAlertsChanged,
            children: [
              _buildSubNotificationTile(
                'School Closure Notifications',
                'Weather-related school closures',
                widget.studentNotificationTypes['school_closure'] ?? false,
                (value) => widget.onStudentNotificationTypeChanged(
                    'school_closure', value),
              ),
              _buildSubNotificationTile(
                'Severe Weather Safety',
                'Safety alerts for students',
                widget.studentNotificationTypes['safety'] ?? false,
                (value) =>
                    widget.onStudentNotificationTypeChanged('safety', value),
              ),
              _buildSubNotificationTile(
                'Transportation Delays',
                'Weather-related transport updates',
                widget.studentNotificationTypes['transport'] ?? false,
                (value) =>
                    widget.onStudentNotificationTypeChanged('transport', value),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          _buildExpandableSection(
            title: 'Traveler Alerts',
            subtitle: 'Travel-focused weather notifications',
            icon: 'flight',
            isExpanded: widget.travelerAlerts,
            onExpandChanged: widget.onTravelerAlertsChanged,
            children: [
              _buildSubNotificationTile(
                'Destination Weather',
                'Weather updates for your destinations',
                widget.travelerNotificationTypes['destination'] ?? false,
                (value) => widget.onTravelerNotificationTypeChanged(
                    'destination', value),
              ),
              _buildSubNotificationTile(
                'Flight Delay Risks',
                'Weather-related flight disruptions',
                widget.travelerNotificationTypes['flight_delays'] ?? false,
                (value) => widget.onTravelerNotificationTypeChanged(
                    'flight_delays', value),
              ),
              _buildSubNotificationTile(
                'Travel Recommendations',
                'Best travel times and conditions',
                widget.travelerNotificationTypes['recommendations'] ?? false,
                (value) => widget.onTravelerNotificationTypeChanged(
                    'recommendations', value),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildExpandableSection({
    required String title,
    required String subtitle,
    required String icon,
    required bool isExpanded,
    required Function(bool) onExpandChanged,
    required List<Widget> children,
  }) {
    return Column(
      children: [
        GestureDetector(
          onTap: () => onExpandChanged(!isExpanded),
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 1.h),
            child: Row(
              children: [
                CustomIconWidget(
                  iconName: icon,
                  color: AppTheme.lightTheme.colorScheme.primary,
                  size: 24,
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style:
                            AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 0.5.h),
                      Text(
                        subtitle,
                        style:
                            AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                          color:
                              AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: isExpanded,
                  onChanged: onExpandChanged,
                  activeColor: AppTheme.lightTheme.colorScheme.primary,
                ),
                SizedBox(width: 2.w),
                CustomIconWidget(
                  iconName: isExpanded ? 'expand_less' : 'expand_more',
                  color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
        isExpanded
            ? Container(
                margin: EdgeInsets.only(left: 8.w, top: 1.h),
                child: Column(
                  children: children,
                ),
              )
            : const SizedBox.shrink(),
      ],
    );
  }

  Widget _buildSubNotificationTile(
    String title,
    String subtitle,
    bool value,
    Function(bool) onChanged,
  ) {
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
                  style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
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
