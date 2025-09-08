import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/agricultural_forecast_cards_widget.dart';
import './widgets/growing_degree_days_widget.dart';
import './widgets/planting_calendar_widget.dart';
import './widgets/quick_action_buttons_widget.dart';
import './widgets/rainfall_tracker_widget.dart';
import './widgets/soil_conditions_card_widget.dart';
import './widgets/soil_moisture_map_widget.dart';
import './widgets/weather_alerts_section_widget.dart';

class FarmerDashboard extends StatefulWidget {
  const FarmerDashboard({Key? key}) : super(key: key);

  @override
  State<FarmerDashboard> createState() => _FarmerDashboardState();
}

class _FarmerDashboardState extends State<FarmerDashboard>
    with TickerProviderStateMixin {
  late TabController _tabController;
  String _selectedFarm = "Main Farm";
  bool _isRefreshing = false;

  // Mock farm data
  final List<String> _farms = ["Main Farm", "North Field", "South Pasture"];

  final Map<String, dynamic> _currentSoilData = {
    "moistureLevels": {
      "surface": 65,
      "6inch": 58,
      "12inch": 72,
    },
    "temperature": {
      "surface": 68,
      "6inch": 62,
      "12inch": 58,
    },
    "frostRisk": "low",
    "lastUpdated": "2 hours ago",
  };

  final Map<String, dynamic> _rainfallData = {
    "recent": 0.8,
    "sevenDay": 2.4,
    "monthlyAverage": 3.2,
    "seasonalAverage": 12.8,
    "status": "deficit",
    "deficitAmount": 0.8,
  };

  final List<Map<String, dynamic>> _plantingWindows = [
    {
      "crop": "Corn",
      "optimalWindow": "Mar 15 - Apr 10",
      "soilTemp": "55°F minimum",
      "status": "optimal",
    },
    {
      "crop": "Soybeans",
      "optimalWindow": "Apr 20 - May 15",
      "soilTemp": "60°F minimum",
      "status": "upcoming",
    },
    {
      "crop": "Winter Wheat",
      "optimalWindow": "Sep 15 - Oct 20",
      "soilTemp": "65°F maximum",
      "status": "completed",
    },
  ];

  final List<Map<String, dynamic>> _weatherAlerts = [
    {
      "type": "frost",
      "title": "Frost Advisory",
      "message": "Frost expected tonight. Protect sensitive crops.",
      "severity": "high",
      "time": "Tonight 10 PM - 8 AM",
    },
    {
      "type": "wind",
      "title": "High Wind Warning",
      "message": "Winds 25-35 mph. Postpone spraying operations.",
      "severity": "medium",
      "time": "Tomorrow 2 PM - 6 PM",
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _refreshFarmData() async {
    setState(() => _isRefreshing = true);
    await Future.delayed(const Duration(seconds: 2));
    setState(() => _isRefreshing = false);
  }

  void _onFarmChanged(String? newFarm) {
    if (newFarm != null) {
      setState(() => _selectedFarm = newFarm);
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
          'Farmer Dashboard',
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
            onSelected: _onFarmChanged,
            itemBuilder: (context) => _farms
                .map((farm) => PopupMenuItem(
                      value: farm,
                      child: Text(farm),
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
                  Text(
                    _selectedFarm,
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
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppTheme.lightTheme.tabBarTheme.labelColor,
          unselectedLabelColor:
              AppTheme.lightTheme.tabBarTheme.unselectedLabelColor,
          indicatorColor: AppTheme.lightTheme.tabBarTheme.indicatorColor,
          tabs: const [
            Tab(text: "Overview"),
            Tab(text: "Fields"),
            Tab(text: "Forecast"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Overview Tab
          RefreshIndicator(
            onRefresh: _refreshFarmData,
            color: AppTheme.lightTheme.primaryColor,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 2.h),
                  SoilConditionsCardWidget(soilData: _currentSoilData),
                  RainfallTrackerWidget(rainfallData: _rainfallData),
                  PlantingCalendarWidget(plantingWindows: _plantingWindows),
                  GrowingDegreeDaysWidget(),
                  WeatherAlertsSectionWidget(alerts: _weatherAlerts),
                  QuickActionButtonsWidget(),
                  SizedBox(height: 2.h),
                ],
              ),
            ),
          ),
          // Fields Tab
          SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 2.h),
                SoilMoistureMapWidget(),
                SizedBox(height: 2.h),
              ],
            ),
          ),
          // Forecast Tab
          SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 2.h),
                AgriculturalForecastCardsWidget(),
                SizedBox(height: 2.h),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
