import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ActivityPlanningWidget extends StatefulWidget {
  final List<Map<String, dynamic>> destinations;
  final DateTimeRange? dateRange;

  const ActivityPlanningWidget({
    Key? key,
    required this.destinations,
    required this.dateRange,
  }) : super(key: key);

  @override
  State<ActivityPlanningWidget> createState() => _ActivityPlanningWidgetState();
}

class _ActivityPlanningWidgetState extends State<ActivityPlanningWidget> {
  int _selectedDestinationIndex = 0;

  List<Map<String, dynamic>> _generateActivitySuggestions(
      Map<String, dynamic> destination) {
    final condition = destination['condition'] as String;
    final precipitation = destination['precipitation'] as int;
    final temperature = destination['temperature'] as int;

    List<Map<String, dynamic>> activities = [];

    // Outdoor activities based on weather
    if (precipitation < 30 && temperature > 15) {
      activities.addAll([
        {
          'name': 'City Walking Tour',
          'type': 'outdoor',
          'optimalTime': '09:00 - 12:00',
          'weatherDependency': 'Low',
          'duration': '3 hours',
          'icon': 'directions_walk',
          'color': Colors.green,
          'description': 'Perfect weather for exploring the city on foot',
        },
        {
          'name': 'Photography Tour',
          'type': 'outdoor',
          'optimalTime': 'Golden Hour (17:00-19:00)',
          'weatherDependency': 'Low',
          'duration': '2 hours',
          'icon': 'camera_alt',
          'color': Colors.blue,
          'description': 'Capture beautiful moments with good lighting',
        },
      ]);
    }

    if (temperature > 20 && precipitation < 20) {
      activities.add({
        'name': 'Outdoor Market Visit',
        'type': 'outdoor',
        'optimalTime': '08:00 - 11:00',
        'weatherDependency': 'Medium',
        'duration': '2-3 hours',
        'icon': 'store',
        'color': Colors.orange,
        'description': 'Cool morning weather ideal for market exploration',
      });
    }

    // Indoor activities
    activities.addAll([
      {
        'name': 'Museum Visit',
        'type': 'indoor',
        'optimalTime': '10:00 - 16:00',
        'weatherDependency': 'None',
        'duration': '2-4 hours',
        'icon': 'museum',
        'color': Colors.purple,
        'description': 'Weather-independent cultural experience',
      },
      {
        'name': 'Local Restaurant Experience',
        'type': 'indoor',
        'optimalTime': '12:00 - 14:00 or 19:00 - 21:00',
        'weatherDependency': 'None',
        'duration': '1-2 hours',
        'icon': 'restaurant',
        'color': Colors.red,
        'description': 'Perfect for any weather condition',
      },
    ]);

    // Rainy weather alternatives
    if (precipitation > 50) {
      activities.addAll([
        {
          'name': 'Shopping Center Visit',
          'type': 'indoor',
          'optimalTime': '10:00 - 18:00',
          'weatherDependency': 'None',
          'duration': '3-5 hours',
          'icon': 'shopping_bag',
          'color': Colors.teal,
          'description': 'Great indoor alternative during heavy rain',
        },
        {
          'name': 'Spa & Wellness',
          'type': 'indoor',
          'optimalTime': '14:00 - 17:00',
          'weatherDependency': 'None',
          'duration': '2-3 hours',
          'icon': 'spa',
          'color': Colors.pink,
          'description': 'Relax indoors while it rains outside',
        },
      ]);
    }

    // Cold weather activities
    if (temperature < 10) {
      activities.add({
        'name': 'Hot Beverage Tour',
        'type': 'mixed',
        'optimalTime': '11:00 - 15:00',
        'weatherDependency': 'Low',
        'duration': '2-3 hours',
        'icon': 'local_cafe',
        'color': Colors.brown,
        'description': 'Warm up with local cafes and hot drinks',
      });
    }

    return activities;
  }

  List<Map<String, dynamic>> _generateHourlyBreakdown(
      Map<String, dynamic> destination) {
    return [
      {
        'time': '08:00',
        'temperature': (destination['temperature'] as int) - 3,
        'condition': 'Clear',
        'precipitation': 5,
        'recommendation': 'Perfect for morning activities',
      },
      {
        'time': '12:00',
        'temperature': destination['temperature'],
        'condition': destination['condition'],
        'precipitation': destination['precipitation'],
        'recommendation': 'Peak activity time',
      },
      {
        'time': '16:00',
        'temperature': (destination['temperature'] as int) + 2,
        'condition': 'Partly Cloudy',
        'precipitation': (destination['precipitation'] as int) + 10,
        'recommendation': 'Good for indoor activities',
      },
      {
        'time': '20:00',
        'temperature': (destination['temperature'] as int) - 5,
        'condition': 'Clear',
        'precipitation': 10,
        'recommendation': 'Evening dining and entertainment',
      },
    ];
  }

  Color _getWeatherDependencyColor(String dependency) {
    switch (dependency.toLowerCase()) {
      case 'none':
        return Colors.green;
      case 'low':
        return Colors.blue;
      case 'medium':
        return Colors.orange;
      case 'high':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.destinations.isEmpty) {
      return const SizedBox.shrink();
    }

    final selectedDestination = widget.destinations[_selectedDestinationIndex];
    final activities = _generateActivitySuggestions(selectedDestination);
    final hourlyBreakdown = _generateHourlyBreakdown(selectedDestination);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Activity Planning",
            style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2.h),

          // Destination Selector
          if (widget.destinations.length > 1) ...[
            Container(
              height: 6.h,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: widget.destinations.length,
                itemBuilder: (context, index) {
                  final destination = widget.destinations[index];
                  final isSelected = index == _selectedDestinationIndex;
                  return Container(
                    margin: EdgeInsets.only(right: 2.w),
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          _selectedDestinationIndex = index;
                        });
                      },
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 4.w, vertical: 1.5.h),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppTheme.lightTheme.primaryColor
                              : AppTheme.lightTheme.cardColor,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isSelected
                                ? AppTheme.lightTheme.primaryColor
                                : AppTheme.lightTheme.colorScheme.outline
                                    .withValues(alpha: 0.3),
                          ),
                        ),
                        child: Text(
                          destination['destination']
                              .toString()
                              .split(',')
                              .first,
                          style: AppTheme.lightTheme.textTheme.bodyMedium
                              ?.copyWith(
                            color: isSelected
                                ? Colors.white
                                : AppTheme.lightTheme.colorScheme.onSurface,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 3.h),
          ],

          // Hourly Weather Breakdown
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Hourly Weather Breakdown",
                  style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 2.h),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: hourlyBreakdown.map((hour) {
                      return Container(
                        margin: EdgeInsets.only(right: 3.w),
                        padding: EdgeInsets.all(3.w),
                        decoration: BoxDecoration(
                          color: AppTheme.lightTheme.primaryColor
                              .withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppTheme.lightTheme.primaryColor
                                .withValues(alpha: 0.3),
                          ),
                        ),
                        child: Column(
                          children: [
                            Text(
                              hour['time'],
                              style: AppTheme.lightTheme.textTheme.bodyMedium
                                  ?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 1.h),
                            Text(
                              "${hour['temperature']}°C",
                              style: AppTheme.lightTheme.textTheme.titleSmall
                                  ?.copyWith(
                                color: AppTheme.lightTheme.primaryColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 0.5.h),
                            Text(
                              "${hour['precipitation']}%",
                              style: AppTheme.lightTheme.textTheme.bodySmall
                                  ?.copyWith(
                                color: Colors.blue,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 1.h),
                            Text(
                              hour['recommendation'],
                              style: AppTheme.lightTheme.textTheme.bodySmall
                                  ?.copyWith(
                                color: AppTheme
                                    .lightTheme.colorScheme.onSurfaceVariant,
                                fontSize: 9.sp,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 3.h),

          // Activity Suggestions
          Text(
            "Recommended Activities",
            style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            ),
          ),
          SizedBox(height: 2.h),

          ...activities
              .map((activity) => Container(
                    margin: EdgeInsets.only(bottom: 2.h),
                    padding: EdgeInsets.all(4.w),
                    decoration: BoxDecoration(
                      color:
                          (activity['color'] as Color).withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color:
                            (activity['color'] as Color).withValues(alpha: 0.2),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(2.5.w),
                              decoration: BoxDecoration(
                                color: activity['color'],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: CustomIconWidget(
                                iconName: activity['icon'],
                                color: Colors.white,
                                size: 5.w,
                              ),
                            ),
                            SizedBox(width: 3.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    activity['name'],
                                    style: AppTheme
                                        .lightTheme.textTheme.titleSmall
                                        ?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(height: 0.5.h),
                                  Text(
                                    activity['description'],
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
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 2.w, vertical: 0.5.h),
                              decoration: BoxDecoration(
                                color: _getWeatherDependencyColor(
                                        activity['weatherDependency'])
                                    .withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: _getWeatherDependencyColor(
                                          activity['weatherDependency'])
                                      .withValues(alpha: 0.3),
                                ),
                              ),
                              child: Text(
                                activity['weatherDependency'],
                                style: AppTheme.lightTheme.textTheme.bodySmall
                                    ?.copyWith(
                                  color: _getWeatherDependencyColor(
                                      activity['weatherDependency']),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 9.sp,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 2.h),
                        Row(
                          children: [
                            _buildActivityDetail("Optimal Time",
                                activity['optimalTime'], 'schedule'),
                            SizedBox(width: 4.w),
                            _buildActivityDetail(
                                "Duration", activity['duration'], 'timer'),
                          ],
                        ),
                      ],
                    ),
                  ))
              .toList(),

          // Weather-Dependent Attractions Note
          Container(
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.colorScheme.tertiary
                  .withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppTheme.lightTheme.colorScheme.tertiary
                    .withValues(alpha: 0.3),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'info',
                      color: AppTheme.lightTheme.colorScheme.tertiary,
                      size: 5.w,
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      "Weather Impact on Attractions",
                      style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.tertiary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 1.h),
                Text(
                  "• Outdoor attractions may close during heavy rain\n• Some viewpoints have reduced visibility in fog\n• Consider backup indoor activities\n• Check attraction websites for weather updates",
                  style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityDetail(String label, String value, String iconName) {
    return Expanded(
      child: Row(
        children: [
          CustomIconWidget(
            iconName: iconName,
            color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            size: 4.w,
          ),
          SizedBox(width: 1.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                    fontSize: 9.sp,
                  ),
                ),
                Text(
                  value,
                  style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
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
