import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/activity_planning_widget.dart';
import './widgets/date_range_selector_widget.dart';
import './widgets/destination_input_widget.dart';
import './widgets/packing_recommendations_widget.dart';
import './widgets/route_weather_analysis_widget.dart';
import './widgets/saved_trips_widget.dart';
import './widgets/travel_alerts_widget.dart';
import './widgets/weather_comparison_matrix_widget.dart';

class TravelWeatherPlanner extends StatefulWidget {
  const TravelWeatherPlanner({Key? key}) : super(key: key);

  @override
  State<TravelWeatherPlanner> createState() => _TravelWeatherPlannerState();
}

class _TravelWeatherPlannerState extends State<TravelWeatherPlanner>
    with TickerProviderStateMixin {
  late TabController _tabController;

  // Mock data for destinations
  List<Map<String, dynamic>> _destinations = [];
  DateTimeRange? _selectedDateRange;
  String _selectedTrip = '';

  // Mock weather data for multiple destinations
  final List<Map<String, dynamic>> _destinationWeatherData = [
    {
      "destination": "Paris, France",
      "temperature": 18,
      "high": 22,
      "low": 14,
      "precipitation": 30,
      "humidity": 65,
      "windSpeed": 12,
      "condition": "Partly Cloudy",
      "optimalTiming": "Excellent for sightseeing",
      "flightRisk": "Low",
      "drivingConditions": "Good",
      "icon":
          "https://images.unsplash.com/photo-1502602898536-47ad22581b52?w=100&h=100&fit=crop&crop=center",
    },
    {
      "destination": "Tokyo, Japan",
      "temperature": 24,
      "high": 28,
      "low": 20,
      "precipitation": 60,
      "humidity": 75,
      "windSpeed": 8,
      "condition": "Light Rain",
      "optimalTiming": "Consider indoor activities",
      "flightRisk": "Medium",
      "drivingConditions": "Moderate",
      "icon":
          "https://images.unsplash.com/photo-1540959733332-eab4deabeeaf?w=100&h=100&fit=crop&crop=center",
    },
    {
      "destination": "Sydney, Australia",
      "temperature": 21,
      "high": 25,
      "low": 17,
      "precipitation": 10,
      "humidity": 55,
      "windSpeed": 15,
      "condition": "Sunny",
      "optimalTiming": "Perfect for outdoor activities",
      "flightRisk": "Low",
      "drivingConditions": "Excellent",
      "icon":
          "https://images.unsplash.com/photo-1506973035872-a4ec16b8e8d9?w=100&h=100&fit=crop&crop=center",
    },
  ];

  final List<Map<String, dynamic>> _savedTrips = [
    {
      "id": "trip1",
      "name": "European Summer Tour",
      "destinations": ["Paris", "Rome", "Barcelona"],
      "dateRange": "Jun 15 - Jul 2, 2024",
      "status": "Planning",
      "weatherAlert": true,
    },
    {
      "id": "trip2",
      "name": "Asia Adventure",
      "destinations": ["Tokyo", "Seoul", "Bangkok"],
      "dateRange": "Mar 10 - Mar 25, 2024",
      "status": "Booked",
      "weatherAlert": false,
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _initializeData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _initializeData() {
    setState(() {
      _destinations = List.from(_destinationWeatherData);
      _selectedDateRange = DateTimeRange(
        start: DateTime.now().add(const Duration(days: 7)),
        end: DateTime.now().add(const Duration(days: 14)),
      );
    });
  }

  void _updateDestinations(List<Map<String, dynamic>> destinations) {
    setState(() {
      _destinations = destinations;
    });
  }

  void _updateDateRange(DateTimeRange dateRange) {
    setState(() {
      _selectedDateRange = dateRange;
    });
  }

  void _exportTravelReport() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "Travel report exported successfully!",
          style: AppTheme.lightTheme.snackBarTheme.contentTextStyle,
        ),
        backgroundColor: AppTheme.lightTheme.snackBarTheme.backgroundColor,
        behavior: AppTheme.lightTheme.snackBarTheme.behavior,
        shape: AppTheme.lightTheme.snackBarTheme.shape,
      ),
    );
  }

  void _saveTrip() {
    if (_destinations.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Please add destinations to save your trip",
            style: AppTheme.lightTheme.snackBarTheme.contentTextStyle,
          ),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "Trip saved successfully!",
          style: AppTheme.lightTheme.snackBarTheme.contentTextStyle,
        ),
        backgroundColor: AppTheme.lightTheme.snackBarTheme.backgroundColor,
        behavior: AppTheme.lightTheme.snackBarTheme.behavior,
        shape: AppTheme.lightTheme.snackBarTheme.shape,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.lightTheme.appBarTheme.backgroundColor,
        elevation: AppTheme.lightTheme.appBarTheme.elevation,
        leading: IconButton(
          icon: CustomIconWidget(
            iconName: 'arrow_back',
            color: AppTheme.lightTheme.appBarTheme.iconTheme?.color ??
                Colors.black,
            size: 6.w,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          "Travel Weather Planner",
          style: AppTheme.lightTheme.appBarTheme.titleTextStyle?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          PopupMenuButton<String>(
            icon: CustomIconWidget(
              iconName: 'more_vert',
              color: AppTheme.lightTheme.appBarTheme.iconTheme?.color ??
                  Colors.black,
              size: 6.w,
            ),
            onSelected: (value) {
              switch (value) {
                case 'export':
                  _exportTravelReport();
                  break;
                case 'save':
                  _saveTrip();
                  break;
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'save',
                child: Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'bookmark',
                      color: AppTheme.lightTheme.primaryColor,
                      size: 5.w,
                    ),
                    SizedBox(width: 2.w),
                    const Text('Save Trip'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'export',
                child: Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'share',
                      color: AppTheme.lightTheme.primaryColor,
                      size: 5.w,
                    ),
                    SizedBox(width: 2.w),
                    const Text('Export Report'),
                  ],
                ),
              ),
            ],
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppTheme.lightTheme.tabBarTheme.labelColor,
          unselectedLabelColor:
              AppTheme.lightTheme.tabBarTheme.unselectedLabelColor,
          indicatorColor: AppTheme.lightTheme.tabBarTheme.indicatorColor,
          labelStyle: AppTheme.lightTheme.tabBarTheme.labelStyle,
          unselectedLabelStyle:
              AppTheme.lightTheme.tabBarTheme.unselectedLabelStyle,
          isScrollable: true,
          tabs: const [
            Tab(text: "Plan Trip"),
            Tab(text: "Weather Analysis"),
            Tab(text: "Travel Alerts"),
            Tab(text: "Saved Trips"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Plan Trip Tab
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 2.h),
                DestinationInputWidget(
                  destinations: _destinations,
                  onDestinationsChanged: _updateDestinations,
                ),
                DateRangeSelectorWidget(
                  selectedRange: _selectedDateRange,
                  onRangeChanged: _updateDateRange,
                ),
                if (_destinations.isNotEmpty) ...[
                  WeatherComparisonMatrixWidget(
                    destinations: _destinations,
                    dateRange: _selectedDateRange,
                  ),
                  PackingRecommendationsWidget(
                    destinations: _destinations,
                    dateRange: _selectedDateRange,
                  ),
                ],
                SizedBox(height: 2.h),
              ],
            ),
          ),
          // Weather Analysis Tab
          SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 2.h),
                if (_destinations.isNotEmpty) ...[
                  RouteWeatherAnalysisWidget(
                    destinations: _destinations,
                    dateRange: _selectedDateRange,
                  ),
                  ActivityPlanningWidget(
                    destinations: _destinations,
                    dateRange: _selectedDateRange,
                  ),
                ] else
                  _buildEmptyState(
                    "No Destinations Selected",
                    "Add destinations in the Plan Trip tab to see detailed weather analysis",
                    'analytics',
                  ),
                SizedBox(height: 2.h),
              ],
            ),
          ),
          // Travel Alerts Tab
          SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 2.h),
                TravelAlertsWidget(
                  destinations: _destinations,
                ),
                SizedBox(height: 2.h),
              ],
            ),
          ),
          // Saved Trips Tab
          SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 2.h),
                SavedTripsWidget(
                  savedTrips: _savedTrips,
                  onTripSelected: (tripId) {
                    setState(() {
                      _selectedTrip = tripId;
                    });
                  },
                ),
                SizedBox(height: 2.h),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(String title, String subtitle, String iconName) {
    return Container(
      padding: EdgeInsets.all(8.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomIconWidget(
            iconName: iconName,
            color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            size: 20.w,
          ),
          SizedBox(height: 3.h),
          Text(
            title,
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 1.h),
          Text(
            subtitle,
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
