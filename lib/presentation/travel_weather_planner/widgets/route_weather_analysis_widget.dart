import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class RouteWeatherAnalysisWidget extends StatelessWidget {
  final List<Map<String, dynamic>> destinations;
  final DateTimeRange? dateRange;

  const RouteWeatherAnalysisWidget({
    Key? key,
    required this.destinations,
    required this.dateRange,
  }) : super(key: key);

  List<Map<String, dynamic>> _generateRouteSegments() {
    if (destinations.length < 2) return [];

    List<Map<String, dynamic>> segments = [];
    for (int i = 0; i < destinations.length - 1; i++) {
      final from = destinations[i];
      final to = destinations[i + 1];
      segments.add({
        'from': from['destination'],
        'to': to['destination'],
        'distance': '${800 + (i * 200)} km',
        'duration': '${2 + i}h 30min',
        'weatherCondition': ['Clear', 'Light Rain', 'Partly Cloudy'][i % 3],
        'flightDelay': ['Low', 'Medium', 'Low'][i % 3],
        'drivingCondition': ['Good', 'Caution', 'Excellent'][i % 3],
        'alternativeRoute': i % 2 == 0,
      });
    }
    return segments;
  }

  Color _getConditionColor(String condition) {
    switch (condition.toLowerCase()) {
      case 'clear':
      case 'sunny':
        return Colors.orange;
      case 'light rain':
      case 'rain':
        return Colors.blue;
      case 'partly cloudy':
      case 'cloudy':
        return Colors.grey;
      default:
        return Colors.grey;
    }
  }

  Color _getRiskColor(String risk) {
    switch (risk.toLowerCase()) {
      case 'low':
        return Colors.green;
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
    final routeSegments = _generateRouteSegments();

    if (destinations.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Route Weather Analysis",
            style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2.h),

          // Real-time Updates Banner
          Container(
            padding: EdgeInsets.all(3.w),
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.colorScheme.secondary
                  .withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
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
                  size: 5.w,
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Real-time Updates",
                        style:
                            AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                          color: AppTheme.lightTheme.colorScheme.secondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 0.5.h),
                      Text(
                        "Weather conditions updated 15 minutes ago",
                        style:
                            AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                          color:
                              AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 2.w,
                  height: 2.w,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
          ),

          if (routeSegments.isNotEmpty) ...[
            SizedBox(height: 3.h),
            Text(
              "Route Segments",
              style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              ),
            ),
            SizedBox(height: 2.h),

            // Route Segments
            ...routeSegments.asMap().entries.map((entry) {
              final index = entry.key;
              final segment = entry.value;
              return _buildRouteSegment(
                  segment, index == routeSegments.length - 1);
            }).toList(),
          ],

          SizedBox(height: 3.h),
          // Transportation Analysis
          _buildTransportationAnalysis(),

          SizedBox(height: 3.h),
          // Alternative Routes
          _buildAlternativeRoutes(),
        ],
      ),
    );
  }

  Widget _buildRouteSegment(Map<String, dynamic> segment, bool isLast) {
    return Container(
      margin: EdgeInsets.only(bottom: isLast ? 0 : 2.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Route Indicator
          Column(
            children: [
              Container(
                padding: EdgeInsets.all(2.w),
                decoration: BoxDecoration(
                  color: AppTheme.lightTheme.primaryColor,
                  shape: BoxShape.circle,
                ),
                child: CustomIconWidget(
                  iconName: 'location_on',
                  color: Colors.white,
                  size: 4.w,
                ),
              ),
              if (!isLast) ...[
                SizedBox(height: 1.h),
                Container(
                  width: 0.5.w,
                  height: 8.h,
                  color: AppTheme.lightTheme.colorScheme.outline
                      .withValues(alpha: 0.5),
                ),
              ],
            ],
          ),
          SizedBox(width: 4.w),
          // Segment Details
          Expanded(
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          "${segment['from']} → ${segment['to']}",
                          style: AppTheme.lightTheme.textTheme.titleSmall
                              ?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 2.w, vertical: 0.5.h),
                        decoration: BoxDecoration(
                          color: _getConditionColor(segment['weatherCondition'])
                              .withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color:
                                _getConditionColor(segment['weatherCondition'])
                                    .withValues(alpha: 0.3),
                          ),
                        ),
                        child: Text(
                          segment['weatherCondition'],
                          style:
                              AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                            color:
                                _getConditionColor(segment['weatherCondition']),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 2.h),
                  Row(
                    children: [
                      Expanded(
                        child: _buildSegmentMetric(
                          "Distance",
                          segment['distance'],
                          'route',
                          Colors.grey,
                        ),
                      ),
                      Expanded(
                        child: _buildSegmentMetric(
                          "Duration",
                          segment['duration'],
                          'schedule',
                          Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 1.h),
                  Row(
                    children: [
                      Expanded(
                        child: _buildSegmentMetric(
                          "Flight Risk",
                          segment['flightDelay'],
                          'flight',
                          _getRiskColor(segment['flightDelay']),
                        ),
                      ),
                      Expanded(
                        child: _buildSegmentMetric(
                          "Driving",
                          segment['drivingCondition'],
                          'directions_car',
                          _getRiskColor(segment['drivingCondition']),
                        ),
                      ),
                    ],
                  ),
                  if (segment['alternativeRoute'] == true) ...[
                    SizedBox(height: 2.h),
                    Container(
                      padding: EdgeInsets.all(2.w),
                      decoration: BoxDecoration(
                        color: AppTheme.lightTheme.colorScheme.tertiary
                            .withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: AppTheme.lightTheme.colorScheme.tertiary
                              .withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        children: [
                          CustomIconWidget(
                            iconName: 'alt_route',
                            color: AppTheme.lightTheme.colorScheme.tertiary,
                            size: 4.w,
                          ),
                          SizedBox(width: 2.w),
                          Text(
                            "Alternative route available",
                            style: AppTheme.lightTheme.textTheme.bodySmall
                                ?.copyWith(
                              color: AppTheme.lightTheme.colorScheme.tertiary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSegmentMetric(
      String label, String value, String iconName, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CustomIconWidget(
              iconName: iconName,
              color: color,
              size: 3.5.w,
            ),
            SizedBox(width: 1.w),
            Text(
              label,
              style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                fontSize: 10.sp,
              ),
            ),
          ],
        ),
        SizedBox(height: 0.5.h),
        Text(
          value,
          style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildTransportationAnalysis() {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Transportation Analysis",
            style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2.h),
          Row(
            children: [
              Expanded(
                child: _buildTransportOption(
                  "Flight",
                  "2 delays expected",
                  'flight',
                  Colors.orange,
                ),
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: _buildTransportOption(
                  "Car",
                  "Good conditions",
                  'directions_car',
                  Colors.green,
                ),
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: _buildTransportOption(
                  "Train",
                  "Normal schedule",
                  'train',
                  Colors.blue,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTransportOption(
      String label, String status, String iconName, Color color) {
    return Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: color.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        children: [
          CustomIconWidget(
            iconName: iconName,
            color: color,
            size: 6.w,
          ),
          SizedBox(height: 1.h),
          Text(
            label,
            style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 0.5.h),
          Text(
            status,
            style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
              color: color,
              fontSize: 9.sp,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildAlternativeRoutes() {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.secondary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color:
              AppTheme.lightTheme.colorScheme.secondary.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomIconWidget(
                iconName: 'alt_route',
                color: AppTheme.lightTheme.colorScheme.secondary,
                size: 5.w,
              ),
              SizedBox(width: 2.w),
              Text(
                "Alternative Route Suggestions",
                style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.secondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          Text(
            "• Consider flying to avoid potential rain on highway route\n• Train option available with 30min longer duration but better weather protection\n• Scenic route adds 2 hours but offers clearer skies",
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
