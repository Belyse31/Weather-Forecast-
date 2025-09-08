import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class PackingRecommendationsWidget extends StatelessWidget {
  final List<Map<String, dynamic>> destinations;
  final DateTimeRange? dateRange;

  const PackingRecommendationsWidget({
    Key? key,
    required this.destinations,
    required this.dateRange,
  }) : super(key: key);

  Map<String, List<String>> _generatePackingRecommendations() {
    if (destinations.isEmpty) return {};

    // Analyze weather conditions across all destinations
    int minTemp = destinations
        .map<int>((d) => d['low'] as int)
        .reduce((a, b) => a < b ? a : b);
    int maxTemp = destinations
        .map<int>((d) => d['high'] as int)
        .reduce((a, b) => a > b ? a : b);
    int maxPrecipitation = destinations
        .map<int>((d) => d['precipitation'] as int)
        .reduce((a, b) => a > b ? a : b);
    bool hasRain = destinations.any((d) => (d['precipitation'] as int) > 40);
    bool hasColdWeather = minTemp < 15;
    bool hasHotWeather = maxTemp > 25;

    Map<String, List<String>> recommendations = {
      'Essential Clothing': [],
      'Weather Protection': [],
      'Footwear': [],
      'Accessories': [],
      'Electronics': [],
      'Activities': [],
    };

    // Essential Clothing
    recommendations['Essential Clothing']!.addAll([
      'Lightweight t-shirts (3-4)',
      'Comfortable jeans/pants (2)',
      'Underwear for ${(dateRange?.duration.inDays ?? 7) + 1} days',
    ]);

    if (hasColdWeather) {
      recommendations['Essential Clothing']!.addAll([
        'Warm sweater/hoodie',
        'Light jacket or cardigan',
        'Long pants (extra pair)',
      ]);
    }

    if (hasHotWeather) {
      recommendations['Essential Clothing']!.addAll([
        'Shorts (2-3 pairs)',
        'Sleeveless tops',
        'Light-colored clothing',
      ]);
    }

    // Weather Protection
    if (hasRain || maxPrecipitation > 30) {
      recommendations['Weather Protection']!.addAll([
        'Waterproof rain jacket',
        'Compact umbrella',
        'Quick-dry clothes',
        'Waterproof bag covers',
      ]);
    }

    if (hasHotWeather) {
      recommendations['Weather Protection']!.addAll([
        'Sunscreen (SPF 30+)',
        'Sunglasses',
        'Sun hat/cap',
        'Light scarf for sun protection',
      ]);
    }

    if (hasColdWeather) {
      recommendations['Weather Protection']!.addAll([
        'Warm gloves',
        'Winter hat/beanie',
        'Thermal underwear',
      ]);
    }

    // Footwear
    recommendations['Footwear']!.addAll([
      'Comfortable walking shoes',
      'Casual sneakers',
      'Flip-flops/sandals',
    ]);

    if (hasRain) {
      recommendations['Footwear']!.add('Waterproof boots');
    }

    if (hasColdWeather) {
      recommendations['Footwear']!.add('Warm winter boots');
    }

    // Accessories
    recommendations['Accessories']!.addAll([
      'Travel adapter',
      'Portable charger',
      'Travel documents wallet',
      'Small backpack/daypack',
    ]);

    // Electronics
    recommendations['Electronics']!.addAll([
      'Phone charger',
      'Camera + memory cards',
      'Headphones',
      'Power bank',
    ]);

    // Activities (based on weather conditions)
    if (!hasRain && hasHotWeather) {
      recommendations['Activities']!.addAll([
        'Swimwear',
        'Beach towel',
        'Water bottle',
        'Outdoor activity gear',
      ]);
    }

    if (hasColdWeather) {
      recommendations['Activities']!.addAll([
        'Indoor entertainment',
        'Warm beverages',
        'Books/e-reader',
      ]);
    }

    return recommendations;
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Essential Clothing':
        return AppTheme.lightTheme.primaryColor;
      case 'Weather Protection':
        return Colors.blue;
      case 'Footwear':
        return Colors.brown;
      case 'Accessories':
        return Colors.purple;
      case 'Electronics':
        return Colors.orange;
      case 'Activities':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  String _getCategoryIcon(String category) {
    switch (category) {
      case 'Essential Clothing':
        return 'checkroom';
      case 'Weather Protection':
        return 'umbrella';
      case 'Footwear':
        return 'hiking';
      case 'Accessories':
        return 'luggage';
      case 'Electronics':
        return 'devices';
      case 'Activities':
        return 'sports';
      default:
        return 'list';
    }
  }

  void _exportPackingList(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "Packing list exported successfully!",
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
    final recommendations = _generatePackingRecommendations();

    if (destinations.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Packing Recommendations",
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              InkWell(
                onTap: () => _exportPackingList(context),
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                  decoration: BoxDecoration(
                    color: AppTheme.lightTheme.colorScheme.secondary
                        .withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppTheme.lightTheme.colorScheme.secondary
                          .withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CustomIconWidget(
                        iconName: 'download',
                        color: AppTheme.lightTheme.colorScheme.secondary,
                        size: 4.w,
                      ),
                      SizedBox(width: 1.w),
                      Text(
                        "Export",
                        style:
                            AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                          color: AppTheme.lightTheme.colorScheme.secondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),

          // Weather Summary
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
                Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'thermostat',
                      color: AppTheme.lightTheme.primaryColor,
                      size: 5.w,
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      "Weather Summary for Your Trip",
                      style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 2.h),
                Row(
                  children: [
                    Expanded(
                      child: _buildWeatherStat(
                        "Temperature Range",
                        "${destinations.map<int>((d) => d['low'] as int).reduce((a, b) => a < b ? a : b)}° - ${destinations.map<int>((d) => d['high'] as int).reduce((a, b) => a > b ? a : b)}°C",
                        'thermostat',
                        AppTheme.lightTheme.primaryColor,
                      ),
                    ),
                    Expanded(
                      child: _buildWeatherStat(
                        "Max Precipitation",
                        "${destinations.map<int>((d) => d['precipitation'] as int).reduce((a, b) => a > b ? a : b)}%",
                        'umbrella',
                        Colors.blue,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(height: 3.h),

          // Packing Categories
          ...recommendations.entries.map((entry) {
            final category = entry.key;
            final items = entry.value;
            if (items.isEmpty) return const SizedBox.shrink();

            return Container(
              margin: EdgeInsets.only(bottom: 2.h),
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: _getCategoryColor(category).withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _getCategoryColor(category).withValues(alpha: 0.2),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(2.w),
                        decoration: BoxDecoration(
                          color: _getCategoryColor(category)
                              .withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: CustomIconWidget(
                          iconName: _getCategoryIcon(category),
                          color: _getCategoryColor(category),
                          size: 5.w,
                        ),
                      ),
                      SizedBox(width: 3.w),
                      Text(
                        category,
                        style:
                            AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                          color: _getCategoryColor(category),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 2.h),
                  ...items
                      .map((item) => Padding(
                            padding: EdgeInsets.only(bottom: 1.h),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  margin: EdgeInsets.only(top: 0.8.h),
                                  width: 1.w,
                                  height: 1.w,
                                  decoration: BoxDecoration(
                                    color: _getCategoryColor(category),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                SizedBox(width: 3.w),
                                Expanded(
                                  child: Text(
                                    item,
                                    style: AppTheme
                                        .lightTheme.textTheme.bodyMedium
                                        ?.copyWith(
                                      color: AppTheme
                                          .lightTheme.colorScheme.onSurface,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ))
                      .toList(),
                ],
              ),
            );
          }).toList(),

          // Smart Packing Tips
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
                      iconName: 'lightbulb',
                      color: AppTheme.lightTheme.colorScheme.tertiary,
                      size: 5.w,
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      "Smart Packing Tips",
                      style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.tertiary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 2.h),
                Text(
                  "• Pack layers for temperature variations between destinations\n• Check airline weight restrictions before packing\n• Keep essentials in carry-on bag\n• Pack weather-appropriate items based on forecast changes\n• Consider laundry options for longer trips",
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

  Widget _buildWeatherStat(
      String label, String value, String iconName, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CustomIconWidget(
              iconName: iconName,
              color: color,
              size: 4.w,
            ),
            SizedBox(width: 1.w),
            Text(
              label,
              style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        SizedBox(height: 0.5.h),
        Text(
          value,
          style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
