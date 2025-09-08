import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class MapLayerControlsWidget extends StatelessWidget {
  final bool showSatellite;
  final bool showTemperature;
  final bool showWind;
  final bool showWarnings;
  final ValueChanged<bool> onSatelliteToggle;
  final ValueChanged<bool> onTemperatureToggle;
  final ValueChanged<bool> onWindToggle;
  final ValueChanged<bool> onWarningsToggle;

  const MapLayerControlsWidget({
    super.key,
    required this.showSatellite,
    required this.showTemperature,
    required this.showWind,
    required this.showWarnings,
    required this.onSatelliteToggle,
    required this.onTemperatureToggle,
    required this.onWindToggle,
    required this.onWarningsToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 12.h,
      right: 4.w,
      child: Container(
        padding: EdgeInsets.all(2.w),
        decoration: BoxDecoration(
          color:
              AppTheme.lightTheme.colorScheme.surface.withValues(alpha: 0.95),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: AppTheme.lightTheme.colorScheme.shadow,
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildLayerToggle(
              icon: 'satellite',
              label: 'Satellite',
              isActive: showSatellite,
              onToggle: onSatelliteToggle,
            ),
            SizedBox(height: 1.h),
            _buildLayerToggle(
              icon: 'thermostat',
              label: 'Temperature',
              isActive: showTemperature,
              onToggle: onTemperatureToggle,
            ),
            SizedBox(height: 1.h),
            _buildLayerToggle(
              icon: 'air',
              label: 'Wind',
              isActive: showWind,
              onToggle: onWindToggle,
            ),
            SizedBox(height: 1.h),
            _buildLayerToggle(
              icon: 'warning',
              label: 'Warnings',
              isActive: showWarnings,
              onToggle: onWarningsToggle,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLayerToggle({
    required String icon,
    required String label,
    required bool isActive,
    required ValueChanged<bool> onToggle,
  }) {
    return InkWell(
      onTap: () => onToggle(!isActive),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.h),
        decoration: BoxDecoration(
          color: isActive
              ? AppTheme.lightTheme.colorScheme.primaryContainer
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomIconWidget(
              iconName: icon,
              color: isActive
                  ? AppTheme.lightTheme.colorScheme.primary
                  : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              size: 20,
            ),
            SizedBox(width: 2.w),
            Text(
              label,
              style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                color: isActive
                    ? AppTheme.lightTheme.colorScheme.primary
                    : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                fontWeight: isActive ? FontWeight.w500 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
