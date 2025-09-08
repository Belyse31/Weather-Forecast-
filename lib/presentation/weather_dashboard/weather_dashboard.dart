import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/current_weather_card.dart';
import './widgets/hourly_forecast_widget.dart';
import './widgets/outfit_recommendation_modal.dart';
import './widgets/quick_actions_widget.dart';
import './widgets/seven_day_forecast_widget.dart';
import './widgets/smart_notification_banner.dart';

class WeatherDashboard extends StatefulWidget {
  const WeatherDashboard({Key? key}) : super(key: key);

  @override
  State<WeatherDashboard> createState() => _WeatherDashboardState();
}

class _WeatherDashboardState extends State<WeatherDashboard>
    with TickerProviderStateMixin {
  late TabController _tabController;
  bool _isRefreshing = false;
  Map<String, dynamic>? _smartNotification;

  // Mock weather data
  final Map<String, dynamic> _currentWeatherData = {
    "location": "New York, NY",
    "temperature": 72,
    "condition": "Partly Cloudy",
    "feelsLike": 75,
    "humidity": 65,
    "windSpeed": 8,
    "uvIndex": 6,
    "precipitation": 20,
    "icon":
        "https://images.unsplash.com/photo-1504608524841-42fe6f032b4b?w=100&h=100&fit=crop&crop=center",
  };

  final List<Map<String, dynamic>> _hourlyForecastData = [
    {
      "time": "Now",
      "temperature": 72,
      "precipitation": 20,
      "icon":
          "https://images.unsplash.com/photo-1504608524841-42fe6f032b4b?w=50&h=50&fit=crop&crop=center",
    },
    {
      "time": "1 PM",
      "temperature": 74,
      "precipitation": 15,
      "icon":
          "https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=50&h=50&fit=crop&crop=center",
    },
    {
      "time": "2 PM",
      "temperature": 76,
      "precipitation": 10,
      "icon":
          "https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=50&h=50&fit=crop&crop=center",
    },
    {
      "time": "3 PM",
      "temperature": 78,
      "precipitation": 5,
      "icon":
          "https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=50&h=50&fit=crop&crop=center",
    },
    {
      "time": "4 PM",
      "temperature": 77,
      "precipitation": 25,
      "icon":
          "https://images.unsplash.com/photo-1504608524841-42fe6f032b4b?w=50&h=50&fit=crop&crop=center",
    },
    {
      "time": "5 PM",
      "temperature": 75,
      "precipitation": 40,
      "icon":
          "https://images.unsplash.com/photo-1515694346937-94d85e41e6f0?w=50&h=50&fit=crop&crop=center",
    },
  ];

  final List<Map<String, dynamic>> _weeklyForecastData = [
    {
      "day": "Today",
      "high": 78,
      "low": 65,
      "humidity": 65,
      "windSpeed": 8,
      "precipitation": 20,
      "description":
          "Partly cloudy with occasional sunshine. Perfect weather for outdoor activities.",
      "icon":
          "https://images.unsplash.com/photo-1504608524841-42fe6f032b4b?w=50&h=50&fit=crop&crop=center",
    },
    {
      "day": "Tomorrow",
      "high": 82,
      "low": 68,
      "humidity": 70,
      "windSpeed": 12,
      "precipitation": 60,
      "description":
          "Scattered thunderstorms expected in the afternoon. Carry an umbrella.",
      "icon":
          "https://images.unsplash.com/photo-1515694346937-94d85e41e6f0?w=50&h=50&fit=crop&crop=center",
    },
    {
      "day": "Wednesday",
      "high": 75,
      "low": 62,
      "humidity": 55,
      "windSpeed": 6,
      "precipitation": 10,
      "description":
          "Clear skies with gentle breeze. Ideal conditions for all outdoor plans.",
      "icon":
          "https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=50&h=50&fit=crop&crop=center",
    },
    {
      "day": "Thursday",
      "high": 79,
      "low": 66,
      "humidity": 60,
      "windSpeed": 9,
      "precipitation": 30,
      "description":
          "Mostly sunny with some clouds. Light winds from the southwest.",
      "icon":
          "https://images.unsplash.com/photo-1504608524841-42fe6f032b4b?w=50&h=50&fit=crop&crop=center",
    },
    {
      "day": "Friday",
      "high": 84,
      "low": 71,
      "humidity": 75,
      "windSpeed": 15,
      "precipitation": 80,
      "description":
          "Heavy rain expected throughout the day. Stay indoors if possible.",
      "icon":
          "https://images.unsplash.com/photo-1515694346937-94d85e41e6f0?w=50&h=50&fit=crop&crop=center",
    },
    {
      "day": "Saturday",
      "high": 77,
      "low": 64,
      "humidity": 50,
      "windSpeed": 7,
      "precipitation": 5,
      "description":
          "Beautiful sunny day with clear skies. Perfect for weekend activities.",
      "icon":
          "https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=50&h=50&fit=crop&crop=center",
    },
    {
      "day": "Sunday",
      "high": 80,
      "low": 67,
      "humidity": 58,
      "windSpeed": 10,
      "precipitation": 15,
      "description":
          "Partly cloudy with warm temperatures. Great day for family outings.",
      "icon":
          "https://images.unsplash.com/photo-1504608524841-42fe6f032b4b?w=50&h=50&fit=crop&crop=center",
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _initializeSmartNotification();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _initializeSmartNotification() {
    // Simulate smart notification for weather change
    setState(() {
      _smartNotification = {
        "type": "rain",
        "message": "Light rain expected",
        "timeLeft": "25 minutes",
      };
    });
  }

  Future<void> _refreshWeatherData() async {
    setState(() {
      _isRefreshing = true;
    });

    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isRefreshing = false;
      // Update last updated time or refresh data here
    });
  }

  void _showOutfitRecommendation() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => OutfitRecommendationModal(
        weatherData: _currentWeatherData,
      ),
    );
  }

  void _onLocationTap() {
    // Navigate to location search or show location picker
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "Location search feature coming soon!",
          style: AppTheme.lightTheme.snackBarTheme.contentTextStyle,
        ),
        backgroundColor: AppTheme.lightTheme.snackBarTheme.backgroundColor,
        behavior: AppTheme.lightTheme.snackBarTheme.behavior,
        shape: AppTheme.lightTheme.snackBarTheme.shape,
      ),
    );
  }

  void _dismissNotification() {
    setState(() {
      _smartNotification = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Custom App Bar with Tab Bar
            Container(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.scaffoldBackgroundColor,
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.lightTheme.colorScheme.shadow,
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: _onLocationTap,
                        child: Row(
                          children: [
                            CustomIconWidget(
                              iconName: 'location_on',
                              color: AppTheme.lightTheme.primaryColor,
                              size: 6.w,
                            ),
                            SizedBox(width: 2.w),
                            Text(
                              _currentWeatherData["location"] as String,
                              style: AppTheme.lightTheme.textTheme.titleMedium
                                  ?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(width: 1.w),
                            CustomIconWidget(
                              iconName: 'keyboard_arrow_down',
                              color: AppTheme
                                  .lightTheme.colorScheme.onSurfaceVariant,
                              size: 5.w,
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          InkWell(
                            onTap: () => Navigator.pushNamed(
                                context, '/smart-notifications-settings'),
                            borderRadius: BorderRadius.circular(20),
                            child: Padding(
                              padding: EdgeInsets.all(2.w),
                              child: CustomIconWidget(
                                iconName: 'notifications',
                                color: AppTheme
                                    .lightTheme.colorScheme.onSurfaceVariant,
                                size: 6.w,
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: () => Navigator.pushNamed(
                                context, '/weather-radar-map'),
                            borderRadius: BorderRadius.circular(20),
                            child: Padding(
                              padding: EdgeInsets.all(2.w),
                              child: CustomIconWidget(
                                iconName: 'radar',
                                color: AppTheme
                                    .lightTheme.colorScheme.onSurfaceVariant,
                                size: 6.w,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 2.h),
                  TabBar(
                    controller: _tabController,
                    labelColor: AppTheme.lightTheme.tabBarTheme.labelColor,
                    unselectedLabelColor:
                        AppTheme.lightTheme.tabBarTheme.unselectedLabelColor,
                    indicatorColor:
                        AppTheme.lightTheme.tabBarTheme.indicatorColor,
                    labelStyle: AppTheme.lightTheme.tabBarTheme.labelStyle,
                    unselectedLabelStyle:
                        AppTheme.lightTheme.tabBarTheme.unselectedLabelStyle,
                    tabs: const [
                      Tab(text: "Dashboard"),
                      Tab(text: "Forecast"),
                      Tab(text: "Alerts"),
                      Tab(text: "Profile"),
                    ],
                  ),
                ],
              ),
            ),
            // Tab Bar View Content
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  // Dashboard Tab
                  RefreshIndicator(
                    onRefresh: _refreshWeatherData,
                    color: AppTheme.lightTheme.primaryColor,
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 2.h),
                          // Smart Notification Banner
                          SmartNotificationBanner(
                            notificationData: _smartNotification,
                            onDismiss: _dismissNotification,
                          ),
                          // Current Weather Card
                          CurrentWeatherCard(weatherData: _currentWeatherData),
                          // Hourly Forecast
                          HourlyForecastWidget(hourlyData: _hourlyForecastData),
                          // Quick Actions
                          QuickActionsWidget(
                            onFarmerToolsTap: () {
                              Navigator.pushNamed(context, '/farmer-dashboard');
                            },
                            onSchoolAlertsTap: () {
                              Navigator.pushNamed(
                                  context, '/school-alert-center');
                            },
                            onTravelPlanningTap: () {
                              Navigator.pushNamed(
                                  context, '/travel-weather-planner');
                            },
                          ),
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
                        SevenDayForecastWidget(weeklyData: _weeklyForecastData),
                        SizedBox(height: 2.h),
                      ],
                    ),
                  ),
                  // Alerts Tab
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomIconWidget(
                          iconName: 'notifications_active',
                          color:
                              AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                          size: 15.w,
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          "No Active Alerts",
                          style: AppTheme.lightTheme.textTheme.titleLarge
                              ?.copyWith(
                            color: AppTheme
                                .lightTheme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        SizedBox(height: 1.h),
                        Text(
                          "You'll be notified when weather alerts are issued for your area",
                          style: AppTheme.lightTheme.textTheme.bodyMedium
                              ?.copyWith(
                            color: AppTheme
                                .lightTheme.colorScheme.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  // Profile Tab
                  SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.all(4.w),
                      child: Column(
                        children: [
                          SizedBox(height: 2.h),
                          CircleAvatar(
                            radius: 15.w,
                            backgroundColor: AppTheme.lightTheme.primaryColor,
                            child: CustomIconWidget(
                              iconName: 'person',
                              color: Colors.white,
                              size: 15.w,
                            ),
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            "Weather User",
                            style: AppTheme.lightTheme.textTheme.titleLarge
                                ?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 1.h),
                          Text(
                            "Premium Member",
                            style: AppTheme.lightTheme.textTheme.bodyMedium
                                ?.copyWith(
                              color: AppTheme.lightTheme.primaryColor,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          _buildProfileOption(
                              "Notification Settings", 'notifications', () {
                            Navigator.pushNamed(
                                context, '/smart-notifications-settings');
                          }),
                          _buildProfileOption(
                              "Location Settings", 'location_on', () {}),
                          _buildProfileOption(
                              "Units & Preferences", 'settings', () {}),
                          _buildProfileOption("Weather Radar", 'radar', () {
                            Navigator.pushNamed(context, '/weather-radar-map');
                          }),
                          _buildProfileOption(
                              "7-Day Forecast", 'calendar_today', () {
                            Navigator.pushNamed(
                                context, '/7-day-weather-forecast');
                          }),
                          _buildProfileOption("Help & Support", 'help', () {}),
                          _buildProfileOption("About", 'info', () {}),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: _tabController.index == 0
          ? FloatingActionButton(
              onPressed: _showOutfitRecommendation,
              backgroundColor:
                  AppTheme.lightTheme.floatingActionButtonTheme.backgroundColor,
              foregroundColor:
                  AppTheme.lightTheme.floatingActionButtonTheme.foregroundColor,
              elevation:
                  AppTheme.lightTheme.floatingActionButtonTheme.elevation,
              shape: AppTheme.lightTheme.floatingActionButtonTheme.shape,
              child: CustomIconWidget(
                iconName: 'checkroom',
                color: Colors.white,
                size: 7.w,
              ),
            )
          : null,
    );
  }

  Widget _buildProfileOption(
      String title, String iconName, VoidCallback onTap) {
    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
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
              CustomIconWidget(
                iconName: iconName,
                color: AppTheme.lightTheme.primaryColor,
                size: 6.w,
              ),
              SizedBox(width: 4.w),
              Expanded(
                child: Text(
                  title,
                  style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              CustomIconWidget(
                iconName: 'arrow_forward_ios',
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                size: 4.w,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
