import 'package:flutter/material.dart';
import '../presentation/smart_notifications_settings/smart_notifications_settings.dart';
import '../presentation/location_permission/location_permission.dart';
import '../presentation/splash_screen/splash_screen.dart';
import '../presentation/7_day_weather_forecast/7_day_weather_forecast.dart';
import '../presentation/weather_radar_map/weather_radar_map.dart';
import '../presentation/weather_dashboard/weather_dashboard.dart';
import '../presentation/farmer_dashboard/farmer_dashboard.dart';
import '../presentation/school_alert_center/school_alert_center.dart';
import '../presentation/travel_weather_planner/travel_weather_planner.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String smartNotificationsSettings =
      '/smart-notifications-settings';
  static const String locationPermission = '/location-permission';
  static const String splash = '/splash-screen';
  static const String sevenDayWeatherForecast = '/7-day-weather-forecast';
  static const String weatherRadarMap = '/weather-radar-map';
  static const String weatherDashboard = '/weather-dashboard';
  static const String farmerDashboard = '/farmer-dashboard';
  static const String schoolAlertCenter = '/school-alert-center';
  static const String travelWeatherPlanner = '/travel-weather-planner';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SplashScreen(),
    smartNotificationsSettings: (context) => const SmartNotificationsSettings(),
    locationPermission: (context) => const LocationPermission(),
    splash: (context) => const SplashScreen(),
    sevenDayWeatherForecast: (context) => const SevenDayWeatherForecast(),
    weatherRadarMap: (context) => const WeatherRadarMap(),
    weatherDashboard: (context) => const WeatherDashboard(),
    farmerDashboard: (context) => const FarmerDashboard(),
    schoolAlertCenter: (context) => const SchoolAlertCenter(),
    travelWeatherPlanner: (context) => const TravelWeatherPlanner(),
    // TODO: Add your other routes here
  };
}
