import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class WeatherIllustrationWidget extends StatelessWidget {
  const WeatherIllustrationWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80.w,
      height: 25.h,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.lightTheme.colorScheme.primary.withValues(alpha: 0.1),
            AppTheme.lightTheme.colorScheme.secondary.withValues(alpha: 0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Central location pin
          Positioned(
            child: Container(
              width: 12.w,
              height: 12.w,
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.primary,
                borderRadius: BorderRadius.circular(8.w),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.lightTheme.colorScheme.primary
                        .withValues(alpha: 0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: CustomIconWidget(
                iconName: 'location_on',
                color: Colors.white,
                size: 6.w,
              ),
            ),
          ),
          // Weather icons around the location pin
          Positioned(
            top: 3.h,
            left: 15.w,
            child: _buildWeatherIcon(
                'wb_sunny', AppTheme.lightTheme.colorScheme.tertiary),
          ),
          Positioned(
            top: 3.h,
            right: 15.w,
            child: _buildWeatherIcon(
                'cloud', AppTheme.lightTheme.colorScheme.secondary),
          ),
          Positioned(
            bottom: 3.h,
            left: 12.w,
            child: _buildWeatherIcon(
                'grain', AppTheme.lightTheme.colorScheme.primary),
          ),
          Positioned(
            bottom: 3.h,
            right: 12.w,
            child: _buildWeatherIcon(
                'air', AppTheme.lightTheme.colorScheme.onSurfaceVariant),
          ),
          // Animated pulse rings
          ...List.generate(3, (index) => _buildPulseRing(index)),
        ],
      ),
    );
  }

  Widget _buildWeatherIcon(String iconName, Color color) {
    return Container(
      width: 8.w,
      height: 8.w,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(4.w),
      ),
      child: CustomIconWidget(
        iconName: iconName,
        color: color,
        size: 4.w,
      ),
    );
  }

  Widget _buildPulseRing(int index) {
    return Positioned.fill(
      child: AnimatedContainer(
        duration: Duration(milliseconds: 1500 + (index * 300)),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          border: Border.all(
            color: AppTheme.lightTheme.colorScheme.primary
                .withValues(alpha: 0.2 - (index * 0.05)),
            width: 1,
          ),
          borderRadius: BorderRadius.circular(20 + (index * 10)),
        ),
      ),
    );
  }
}
