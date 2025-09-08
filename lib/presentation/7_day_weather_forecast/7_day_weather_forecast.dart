import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/forecast_card_widget.dart';
import './widgets/weather_radar_bottom_sheet.dart';

class SevenDayWeatherForecast extends StatefulWidget {
  const SevenDayWeatherForecast({Key? key}) : super(key: key);

  @override
  State<SevenDayWeatherForecast> createState() =>
      _SevenDayWeatherForecastState();
}

class _SevenDayWeatherForecastState extends State<SevenDayWeatherForecast> {
  bool _isLoading = false;
  int? _expandedCardIndex;
  final ScrollController _scrollController = ScrollController();

  // Mock data for 7-day weather forecast
  final List<Map<String, dynamic>> _forecastData = [
    {
      "day": "Today",
      "date": "Sep 8",
      "weatherIcon":
          "https://images.unsplash.com/photo-1504608524841-42fe6f032b4b?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
      "highTemp": 78,
      "lowTemp": 62,
      "precipitation": 15,
      "description":
          "Partly cloudy with gentle breeze. Perfect weather for outdoor activities and light exercise.",
      "humidity": 65,
      "windSpeed": 8,
      "pressure": 1013,
      "sunrise": "6:42 AM",
      "sunset": "7:18 PM",
      "activitySuggestions": [
        "Morning jog",
        "Picnic",
        "Outdoor dining",
        "Photography"
      ],
      "outfitRecommendation": "Light layers with a jacket for evening",
      "hourlyForecast": [
        {
          "time": "9 AM",
          "temp": 68,
          "icon":
              "https://images.unsplash.com/photo-1504608524841-42fe6f032b4b?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 10
        },
        {
          "time": "12 PM",
          "temp": 75,
          "icon":
              "https://images.unsplash.com/photo-1504608524841-42fe6f032b4b?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 5
        },
        {
          "time": "3 PM",
          "temp": 78,
          "icon":
              "https://images.unsplash.com/photo-1504608524841-42fe6f032b4b?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 15
        },
        {
          "time": "6 PM",
          "temp": 72,
          "icon":
              "https://images.unsplash.com/photo-1504608524841-42fe6f032b4b?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 20
        },
        {
          "time": "9 PM",
          "temp": 65,
          "icon":
              "https://images.unsplash.com/photo-1504608524841-42fe6f032b4b?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 10
        },
      ]
    },
    {
      "day": "Monday",
      "date": "Sep 9",
      "weatherIcon":
          "https://images.unsplash.com/photo-1534088568595-a066f410bcda?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
      "highTemp": 82,
      "lowTemp": 68,
      "precipitation": 5,
      "description":
          "Sunny and warm with clear skies. Excellent visibility and comfortable temperatures throughout the day.",
      "humidity": 55,
      "windSpeed": 6,
      "pressure": 1018,
      "sunrise": "6:43 AM",
      "sunset": "7:16 PM",
      "activitySuggestions": ["Beach day", "Hiking", "Cycling", "Barbecue"],
      "outfitRecommendation": "Light clothing, sunglasses, and sunscreen",
      "hourlyForecast": [
        {
          "time": "9 AM",
          "temp": 72,
          "icon":
              "https://images.unsplash.com/photo-1534088568595-a066f410bcda?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 0
        },
        {
          "time": "12 PM",
          "temp": 79,
          "icon":
              "https://images.unsplash.com/photo-1534088568595-a066f410bcda?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 0
        },
        {
          "time": "3 PM",
          "temp": 82,
          "icon":
              "https://images.unsplash.com/photo-1534088568595-a066f410bcda?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 5
        },
        {
          "time": "6 PM",
          "temp": 78,
          "icon":
              "https://images.unsplash.com/photo-1534088568595-a066f410bcda?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 0
        },
        {
          "time": "9 PM",
          "temp": 71,
          "icon":
              "https://images.unsplash.com/photo-1534088568595-a066f410bcda?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 0
        },
      ]
    },
    {
      "day": "Tuesday",
      "date": "Sep 10",
      "weatherIcon":
          "https://images.unsplash.com/photo-1515694346937-94d85e41e6f0?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
      "highTemp": 75,
      "lowTemp": 58,
      "precipitation": 75,
      "description":
          "Rainy day with intermittent showers. Cooler temperatures and overcast skies expected throughout the day.",
      "humidity": 85,
      "windSpeed": 12,
      "pressure": 1008,
      "sunrise": "6:44 AM",
      "sunset": "7:15 PM",
      "activitySuggestions": [
        "Indoor activities",
        "Museum visit",
        "Reading",
        "Cooking"
      ],
      "outfitRecommendation": "Waterproof jacket, umbrella, and warm layers",
      "hourlyForecast": [
        {
          "time": "9 AM",
          "temp": 62,
          "icon":
              "https://images.unsplash.com/photo-1515694346937-94d85e41e6f0?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 60
        },
        {
          "time": "12 PM",
          "temp": 68,
          "icon":
              "https://images.unsplash.com/photo-1515694346937-94d85e41e6f0?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 80
        },
        {
          "time": "3 PM",
          "temp": 75,
          "icon":
              "https://images.unsplash.com/photo-1515694346937-94d85e41e6f0?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 75
        },
        {
          "time": "6 PM",
          "temp": 70,
          "icon":
              "https://images.unsplash.com/photo-1515694346937-94d85e41e6f0?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 65
        },
        {
          "time": "9 PM",
          "temp": 63,
          "icon":
              "https://images.unsplash.com/photo-1515694346937-94d85e41e6f0?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 70
        },
      ]
    },
    {
      "day": "Wednesday",
      "date": "Sep 11",
      "weatherIcon":
          "https://images.unsplash.com/photo-1504608524841-42fe6f032b4b?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
      "highTemp": 79,
      "lowTemp": 64,
      "precipitation": 25,
      "description":
          "Partly cloudy with occasional sun breaks. Mild temperatures and light winds make for pleasant conditions.",
      "humidity": 70,
      "windSpeed": 7,
      "pressure": 1015,
      "sunrise": "6:45 AM",
      "sunset": "7:13 PM",
      "activitySuggestions": [
        "Walking",
        "Gardening",
        "Outdoor lunch",
        "Sightseeing"
      ],
      "outfitRecommendation": "Comfortable layers with light sweater",
      "hourlyForecast": [
        {
          "time": "9 AM",
          "temp": 67,
          "icon":
              "https://images.unsplash.com/photo-1504608524841-42fe6f032b4b?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 20
        },
        {
          "time": "12 PM",
          "temp": 74,
          "icon":
              "https://images.unsplash.com/photo-1504608524841-42fe6f032b4b?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 15
        },
        {
          "time": "3 PM",
          "temp": 79,
          "icon":
              "https://images.unsplash.com/photo-1504608524841-42fe6f032b4b?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 25
        },
        {
          "time": "6 PM",
          "temp": 76,
          "icon":
              "https://images.unsplash.com/photo-1504608524841-42fe6f032b4b?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 30
        },
        {
          "time": "9 PM",
          "temp": 69,
          "icon":
              "https://images.unsplash.com/photo-1504608524841-42fe6f032b4b?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 20
        },
      ]
    },
    {
      "day": "Thursday",
      "date": "Sep 12",
      "weatherIcon":
          "https://images.unsplash.com/photo-1534088568595-a066f410bcda?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
      "highTemp": 85,
      "lowTemp": 71,
      "precipitation": 10,
      "description":
          "Hot and sunny with minimal cloud cover. High UV index expected, perfect for summer activities.",
      "humidity": 50,
      "windSpeed": 5,
      "pressure": 1020,
      "sunrise": "6:46 AM",
      "sunset": "7:12 PM",
      "activitySuggestions": [
        "Swimming",
        "Beach volleyball",
        "Ice cream",
        "Water sports"
      ],
      "outfitRecommendation": "Lightweight clothing, hat, and strong sunscreen",
      "hourlyForecast": [
        {
          "time": "9 AM",
          "temp": 75,
          "icon":
              "https://images.unsplash.com/photo-1534088568595-a066f410bcda?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 5
        },
        {
          "time": "12 PM",
          "temp": 82,
          "icon":
              "https://images.unsplash.com/photo-1534088568595-a066f410bcda?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 0
        },
        {
          "time": "3 PM",
          "temp": 85,
          "icon":
              "https://images.unsplash.com/photo-1534088568595-a066f410bcda?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 10
        },
        {
          "time": "6 PM",
          "temp": 81,
          "icon":
              "https://images.unsplash.com/photo-1534088568595-a066f410bcda?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 5
        },
        {
          "time": "9 PM",
          "temp": 76,
          "icon":
              "https://images.unsplash.com/photo-1534088568595-a066f410bcda?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 0
        },
      ]
    },
    {
      "day": "Friday",
      "date": "Sep 13",
      "weatherIcon":
          "https://images.unsplash.com/photo-1515694346937-94d85e41e6f0?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
      "highTemp": 72,
      "lowTemp": 55,
      "precipitation": 85,
      "description":
          "Heavy rain expected with thunderstorms possible. Cooler temperatures and strong winds throughout the day.",
      "humidity": 90,
      "windSpeed": 15,
      "pressure": 1005,
      "sunrise": "6:47 AM",
      "sunset": "7:10 PM",
      "activitySuggestions": [
        "Stay indoors",
        "Movie marathon",
        "Board games",
        "Cozy reading"
      ],
      "outfitRecommendation":
          "Heavy rain gear, warm clothing, and waterproof boots",
      "hourlyForecast": [
        {
          "time": "9 AM",
          "temp": 58,
          "icon":
              "https://images.unsplash.com/photo-1515694346937-94d85e41e6f0?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 80
        },
        {
          "time": "12 PM",
          "temp": 65,
          "icon":
              "https://images.unsplash.com/photo-1515694346937-94d85e41e6f0?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 90
        },
        {
          "time": "3 PM",
          "temp": 72,
          "icon":
              "https://images.unsplash.com/photo-1515694346937-94d85e41e6f0?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 85
        },
        {
          "time": "6 PM",
          "temp": 68,
          "icon":
              "https://images.unsplash.com/photo-1515694346937-94d85e41e6f0?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 75
        },
        {
          "time": "9 PM",
          "temp": 60,
          "icon":
              "https://images.unsplash.com/photo-1515694346937-94d85e41e6f0?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 80
        },
      ]
    },
    {
      "day": "Saturday",
      "date": "Sep 14",
      "weatherIcon":
          "https://images.unsplash.com/photo-1504608524841-42fe6f032b4b?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
      "highTemp": 77,
      "lowTemp": 61,
      "precipitation": 35,
      "description":
          "Partly cloudy with clearing skies. Temperatures returning to comfortable levels with light breeze.",
      "humidity": 75,
      "windSpeed": 9,
      "pressure": 1012,
      "sunrise": "6:48 AM",
      "sunset": "7:08 PM",
      "activitySuggestions": [
        "Farmers market",
        "Light hiking",
        "Outdoor brunch",
        "Park visit"
      ],
      "outfitRecommendation": "Layered clothing with light jacket for morning",
      "hourlyForecast": [
        {
          "time": "9 AM",
          "temp": 64,
          "icon":
              "https://images.unsplash.com/photo-1504608524841-42fe6f032b4b?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 40
        },
        {
          "time": "12 PM",
          "temp": 72,
          "icon":
              "https://images.unsplash.com/photo-1504608524841-42fe6f032b4b?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 25
        },
        {
          "time": "3 PM",
          "temp": 77,
          "icon":
              "https://images.unsplash.com/photo-1504608524841-42fe6f032b4b?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 35
        },
        {
          "time": "6 PM",
          "temp": 74,
          "icon":
              "https://images.unsplash.com/photo-1504608524841-42fe6f032b4b?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 30
        },
        {
          "time": "9 PM",
          "temp": 67,
          "icon":
              "https://images.unsplash.com/photo-1504608524841-42fe6f032b4b?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
          "precipitation": 25
        },
      ]
    },
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _refreshForecast() async {
    setState(() {
      _isLoading = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _toggleCardExpansion(int index) {
    setState(() {
      _expandedCardIndex = _expandedCardIndex == index ? null : index;
    });
  }

  void _setReminder(int index) {
    final forecast = _forecastData[index];
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Reminder set for ${forecast['day']} weather'),
        action: SnackBarAction(
          label: 'View',
          onPressed: () {},
        ),
      ),
    );
  }

  void _shareForecast(int index) {
    final forecast = _forecastData[index];
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sharing ${forecast['day']} forecast'),
        action: SnackBarAction(
          label: 'Share',
          onPressed: () {},
        ),
      ),
    );
  }

  void _addToCalendar(int index) {
    final forecast = _forecastData[index];
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added ${forecast['day']} weather to calendar'),
        action: SnackBarAction(
          label: 'View',
          onPressed: () {},
        ),
      ),
    );
  }

  void _showWeatherRadar() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const WeatherRadarBottomSheet(),
    );
  }

  void _changeLocation() {
    Navigator.pushNamed(context, '/location-permission');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: _buildAppBar(),
      body: RefreshIndicator(
        onRefresh: _refreshForecast,
        color: AppTheme.lightTheme.colorScheme.primary,
        child: _isLoading ? _buildLoadingState() : _buildForecastList(),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showWeatherRadar,
        icon: CustomIconWidget(
          iconName: 'radar',
          size: 5.w,
          color: Colors.white,
        ),
        label: Text('Weather Radar'),
        backgroundColor: AppTheme.lightTheme.colorScheme.primary,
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
          size: 6.w,
          color: AppTheme.lightTheme.colorScheme.onSurface,
        ),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '7-Day Forecast',
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            'San Francisco, CA',
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          onPressed: _changeLocation,
          icon: CustomIconWidget(
            iconName: 'location_on',
            size: 6.w,
            color: AppTheme.lightTheme.colorScheme.primary,
          ),
        ),
        IconButton(
          onPressed: _refreshForecast,
          icon: CustomIconWidget(
            iconName: 'refresh',
            size: 6.w,
            color: AppTheme.lightTheme.colorScheme.onSurface,
          ),
        ),
      ],
    );
  }

  Widget _buildLoadingState() {
    return ListView.builder(
      controller: _scrollController,
      padding: EdgeInsets.symmetric(vertical: 2.h),
      itemCount: 7,
      itemBuilder: (context, index) {
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
          height: 12.h,
          decoration: BoxDecoration(
            color: AppTheme.lightTheme.colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: CircularProgressIndicator(
              color: AppTheme.lightTheme.colorScheme.primary,
            ),
          ),
        );
      },
    );
  }

  Widget _buildForecastList() {
    return ListView.builder(
      controller: _scrollController,
      padding: EdgeInsets.symmetric(vertical: 2.h),
      itemCount: _forecastData.length,
      itemBuilder: (context, index) {
        return ForecastCardWidget(
          forecastData: _forecastData[index],
          isExpanded: _expandedCardIndex == index,
          onTap: () => _toggleCardExpansion(index),
          onSetReminder: () => _setReminder(index),
          onShareForecast: () => _shareForecast(index),
          onAddToCalendar: () => _addToCalendar(index),
        );
      },
    );
  }
}
