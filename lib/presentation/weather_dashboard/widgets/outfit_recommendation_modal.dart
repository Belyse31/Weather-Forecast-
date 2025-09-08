import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class OutfitRecommendationModal extends StatelessWidget {
  final Map<String, dynamic> weatherData;

  const OutfitRecommendationModal({
    Key? key,
    required this.weatherData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final temperature = weatherData["temperature"] as int? ?? 0;
    final condition = weatherData["condition"] as String? ?? "";
    final windSpeed = weatherData["windSpeed"] as int? ?? 0;
    final precipitation = weatherData["precipitation"] as int? ?? 0;

    return Container(
      padding: EdgeInsets.all(6.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Outfit Recommendation",
                style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              InkWell(
                onTap: () => Navigator.pop(context),
                borderRadius: BorderRadius.circular(20),
                child: Padding(
                  padding: EdgeInsets.all(2.w),
                  child: CustomIconWidget(
                    iconName: 'close',
                    color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                    size: 6.w,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 3.h),
          Container(
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.primaryColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                CustomIconWidget(
                  iconName: 'thermostat',
                  color: AppTheme.lightTheme.primaryColor,
                  size: 8.w,
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Current Weather",
                        style:
                            AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        "$temperature° • $condition",
                        style: AppTheme.lightTheme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 3.h),
          Text(
            "Recommended Outfit",
            style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2.h),
          ..._getOutfitRecommendations(
                  temperature, condition, windSpeed, precipitation)
              .map((item) => _buildOutfitItem(item))
              .toList(),
          SizedBox(height: 3.h),
          Container(
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.colorScheme.tertiary
                  .withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                CustomIconWidget(
                  iconName: 'lightbulb',
                  color: AppTheme.lightTheme.colorScheme.tertiary,
                  size: 6.w,
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Text(
                    _getWeatherTip(temperature, condition, precipitation),
                    style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                      color: AppTheme.lightTheme.colorScheme.tertiary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 2.h),
        ],
      ),
    );
  }

  Widget _buildOutfitItem(Map<String, String> item) {
    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          CustomIconWidget(
            iconName: item["icon"]!,
            color: AppTheme.lightTheme.primaryColor,
            size: 6.w,
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item["category"]!,
                  style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  item["recommendation"]!,
                  style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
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

  List<Map<String, String>> _getOutfitRecommendations(
      int temp, String condition, int wind, int precipitation) {
    List<Map<String, String>> recommendations = [];

    // Top layer recommendations
    if (temp < 32) {
      recommendations.add({
        "category": "Outer Layer",
        "recommendation": "Heavy winter coat or parka",
        "icon": "ac_unit",
      });
    } else if (temp < 50) {
      recommendations.add({
        "category": "Outer Layer",
        "recommendation": "Warm jacket or coat",
        "icon": "checkroom",
      });
    } else if (temp < 65) {
      recommendations.add({
        "category": "Outer Layer",
        "recommendation": "Light jacket or sweater",
        "icon": "checkroom",
      });
    } else if (temp < 75) {
      recommendations.add({
        "category": "Top",
        "recommendation": "Long sleeve shirt or light sweater",
        "icon": "dry_cleaning",
      });
    } else {
      recommendations.add({
        "category": "Top",
        "recommendation": "T-shirt or tank top",
        "icon": "dry_cleaning",
      });
    }

    // Bottom layer recommendations
    if (temp < 40) {
      recommendations.add({
        "category": "Bottom",
        "recommendation": "Warm pants or jeans with thermal underwear",
        "icon": "straighten",
      });
    } else if (temp < 65) {
      recommendations.add({
        "category": "Bottom",
        "recommendation": "Long pants or jeans",
        "icon": "straighten",
      });
    } else {
      recommendations.add({
        "category": "Bottom",
        "recommendation": "Shorts or light pants",
        "icon": "straighten",
      });
    }

    // Footwear recommendations
    if (precipitation > 50 || condition.toLowerCase().contains("rain")) {
      recommendations.add({
        "category": "Footwear",
        "recommendation": "Waterproof boots or shoes",
        "icon": "water_drop",
      });
    } else if (temp < 32) {
      recommendations.add({
        "category": "Footwear",
        "recommendation": "Insulated boots",
        "icon": "ac_unit",
      });
    } else {
      recommendations.add({
        "category": "Footwear",
        "recommendation": "Comfortable shoes or sneakers",
        "icon": "directions_walk",
      });
    }

    // Accessories
    if (wind > 15 || temp < 50) {
      recommendations.add({
        "category": "Accessories",
        "recommendation": "Hat and gloves recommended",
        "icon": "face",
      });
    }

    if (precipitation > 30) {
      recommendations.add({
        "category": "Rain Gear",
        "recommendation": "Umbrella or rain jacket",
        "icon": "umbrella",
      });
    }

    return recommendations;
  }

  String _getWeatherTip(int temp, String condition, int precipitation) {
    if (precipitation > 50) {
      return "High chance of rain today. Don't forget your umbrella and waterproof gear!";
    } else if (temp < 32) {
      return "Freezing temperatures expected. Layer up and protect exposed skin.";
    } else if (temp > 85) {
      return "Hot weather ahead. Stay hydrated and wear light, breathable fabrics.";
    } else if (condition.toLowerCase().contains("wind")) {
      return "Windy conditions expected. Secure loose clothing and consider a windbreaker.";
    } else {
      return "Perfect weather for outdoor activities. Dress comfortably and enjoy your day!";
    }
  }
}
