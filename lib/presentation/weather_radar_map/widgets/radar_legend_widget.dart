import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class RadarLegendWidget extends StatelessWidget {
  const RadarLegendWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(4.w),
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface.withValues(alpha: 0.95),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Precipitation Intensity',
            style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2.h),
          ..._buildLegendItems(),
          SizedBox(height: 2.h),
          Text(
            'Updated: ${DateTime.now().toString().substring(11, 16)}',
            style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildLegendItems() {
    final legendData = [
      {
        'color': Color(0xFF00FF00),
        'label': 'Light Rain',
        'range': '0.1-2.5 mm/h'
      },
      {
        'color': Color(0xFF32CD32),
        'label': 'Light-Moderate',
        'range': '2.5-7.5 mm/h'
      },
      {
        'color': Color(0xFFFFFF00),
        'label': 'Moderate Rain',
        'range': '7.5-15 mm/h'
      },
      {
        'color': Color(0xFFFF8C00),
        'label': 'Heavy Rain',
        'range': '15-30 mm/h'
      },
      {
        'color': Color(0xFFFF0000),
        'label': 'Very Heavy',
        'range': '30-50 mm/h'
      },
      {'color': Color(0xFF8B00FF), 'label': 'Extreme', 'range': '50+ mm/h'},
    ];

    return legendData
        .map((item) => Padding(
              padding: EdgeInsets.only(bottom: 1.h),
              child: Row(
                children: [
                  Container(
                    width: 4.w,
                    height: 2.h,
                    decoration: BoxDecoration(
                      color: item['color'] as Color,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['label'] as String,
                          style: AppTheme.lightTheme.textTheme.bodyMedium
                              ?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          item['range'] as String,
                          style:
                              AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                            color: AppTheme
                                .lightTheme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ))
        .toList();
  }
}
