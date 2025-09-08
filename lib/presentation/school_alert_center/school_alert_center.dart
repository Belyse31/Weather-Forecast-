import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/active_alerts_section_widget.dart';
import './widgets/alert_status_indicator_widget.dart';
import './widgets/emergency_preparedness_section_widget.dart';
import './widgets/forecast_impact_assessment_widget.dart';
import './widgets/historical_closure_data_widget.dart';
import './widgets/notification_settings_widget.dart';
import './widgets/school_quick_actions_widget.dart';
import './widgets/subscription_management_widget.dart';

class SchoolAlertCenter extends StatefulWidget {
  const SchoolAlertCenter({Key? key}) : super(key: key);

  @override
  State<SchoolAlertCenter> createState() => _SchoolAlertCenterState();
}

class _SchoolAlertCenterState extends State<SchoolAlertCenter>
    with TickerProviderStateMixin {
  late TabController _tabController;
  String _selectedDistrict = "Jefferson County Schools";
  bool _isRefreshing = false;

  // Mock school district data
  final List<String> _districts = [
    "Jefferson County Schools",
    "Madison City Schools",
    "Franklin Township Schools",
    "Lincoln Academy District"
  ];

  final Map<String, dynamic> _currentAlertStatus = {
    "status": "normal", // normal, watch, closure
    "statusMessage": "All schools operating normally",
    "lastUpdated": "30 minutes ago",
    "nextUpdate": "6:00 AM tomorrow",
  };

  final List<Map<String, dynamic>> _activeAlerts = [
    {
      "type": "watch",
      "title": "Winter Weather Watch",
      "message":
          "Monitoring conditions for potential snow accumulation tomorrow evening",
      "timestamp": "2 hours ago",
      "source": "National Weather Service",
      "schools": ["All District Schools"],
      "probability": 65,
    },
  ];

  final Map<String, dynamic> _forecastImpact = {
    "tomorrowPrediction": "normal",
    "confidence": "high",
    "factors": [
      "Temperature: 42°F (above freezing)",
      "Precipitation: 10% chance",
      "Wind: Light breeze 5-8 mph",
    ],
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _refreshAlertData() async {
    setState(() => _isRefreshing = true);
    await Future.delayed(const Duration(seconds: 2));
    setState(() => _isRefreshing = false);
  }

  void _onDistrictChanged(String? newDistrict) {
    if (newDistrict != null) {
      setState(() => _selectedDistrict = newDistrict);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.lightTheme.appBarTheme.backgroundColor,
        foregroundColor: AppTheme.lightTheme.appBarTheme.foregroundColor,
        elevation: AppTheme.lightTheme.appBarTheme.elevation,
        title: Text(
          'School Alert Center',
          style: AppTheme.lightTheme.appBarTheme.titleTextStyle,
        ),
        leading: IconButton(
          icon: CustomIconWidget(
            iconName: 'arrow_back',
            color: AppTheme.lightTheme.appBarTheme.foregroundColor,
            size: 6.w,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          PopupMenuButton<String>(
            onSelected: _onDistrictChanged,
            itemBuilder: (context) => _districts
                .map((district) => PopupMenuItem(
                      value: district,
                      child: Text(district),
                    ))
                .toList(),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
              margin: EdgeInsets.only(right: 4.w),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.primaryColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomIconWidget(
                    iconName: 'school',
                    color: AppTheme.lightTheme.primaryColor,
                    size: 4.w,
                  ),
                  SizedBox(width: 1.w),
                  Text(
                    'District',
                    style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppTheme.lightTheme.primaryColor,
                    ),
                  ),
                  SizedBox(width: 1.w),
                  CustomIconWidget(
                    iconName: 'keyboard_arrow_down',
                    color: AppTheme.lightTheme.primaryColor,
                    size: 4.w,
                  ),
                ],
              ),
            ),
          ),
          IconButton(
            icon: CustomIconWidget(
              iconName: 'contact_phone',
              color: AppTheme.lightTheme.appBarTheme.foregroundColor,
              size: 6.w,
            ),
            onPressed: () {
              _showEmergencyContacts(context);
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppTheme.lightTheme.tabBarTheme.labelColor,
          unselectedLabelColor:
              AppTheme.lightTheme.tabBarTheme.unselectedLabelColor,
          indicatorColor: AppTheme.lightTheme.tabBarTheme.indicatorColor,
          tabs: const [
            Tab(text: "Alerts"),
            Tab(text: "Forecast"),
            Tab(text: "History"),
            Tab(text: "Settings"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Alerts Tab
          RefreshIndicator(
            onRefresh: _refreshAlertData,
            color: AppTheme.lightTheme.primaryColor,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 2.h),
                  AlertStatusIndicatorWidget(
                    alertStatus: _currentAlertStatus,
                    district: _selectedDistrict,
                  ),
                  ActiveAlertsSectionWidget(alerts: _activeAlerts),
                  SchoolQuickActionsWidget(),
                  SizedBox(height: 2.h),
                ],
              ),
            ),
          ),
          // Forecast Tab
          SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 2.h),
                ForecastImpactAssessmentWidget(forecastData: _forecastImpact),
                SizedBox(height: 2.h),
              ],
            ),
          ),
          // History Tab
          SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 2.h),
                HistoricalClosureDataWidget(),
                SizedBox(height: 2.h),
              ],
            ),
          ),
          // Settings Tab
          SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 2.h),
                SubscriptionManagementWidget(
                  districts: _districts,
                  selectedDistrict: _selectedDistrict,
                ),
                NotificationSettingsWidget(),
                EmergencyPreparednessSection(),
                SizedBox(height: 2.h),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showEmergencyContacts(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: 50.h,
        padding: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.cardColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 10.w,
                height: 0.5.h,
                decoration: BoxDecoration(
                  color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              'Emergency Contacts',
              style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 2.h),
            _buildContactItem(
              'District Office',
              '(555) 123-4567',
              'Main administrative office',
            ),
            _buildContactItem(
              'Transportation',
              '(555) 123-4568',
              'Bus routes and delays',
            ),
            _buildContactItem(
              'Emergency Line',
              '(555) 123-EMERGENCY',
              '24/7 emergency hotline',
            ),
            _buildContactItem(
              'Automated System',
              '(555) 123-INFO',
              'Automated closure updates',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactItem(String title, String number, String description) {
    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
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
            iconName: 'phone',
            color: AppTheme.lightTheme.primaryColor,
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
                  ),
                ),
                Text(
                  number,
                  style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                    color: AppTheme.lightTheme.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  description,
                  style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
