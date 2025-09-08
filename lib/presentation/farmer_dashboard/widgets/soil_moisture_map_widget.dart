import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class SoilMoistureMapWidget extends StatelessWidget {
  const SoilMoistureMapWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Mock field data
    final List<Map<String, dynamic>> fieldData = [
      {
        "fieldName": "North Field A",
        "moisture": 72,
        "size": "25 acres",
        "crop": "Corn",
        "status": "optimal",
      },
      {
        "fieldName": "North Field B",
        "moisture": 45,
        "size": "18 acres",
        "crop": "Soybeans",
        "status": "low",
      },
      {
        "fieldName": "South Pasture",
        "moisture": 85,
        "size": "40 acres",
        "crop": "Alfalfa",
        "status": "high",
      },
      {
        "fieldName": "East Bottom",
        "moisture": 68,
        "size": "30 acres",
        "crop": "Wheat",
        "status": "optimal",
      },
    ];

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Field Moisture Map',
                  style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                GestureDetector(
                  onTap: () {},
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CustomIconWidget(
                        iconName: 'map',
                        color: AppTheme.lightTheme.primaryColor,
                        size: 4.w,
                      ),
                      SizedBox(width: 1.w),
                      Text(
                        'Full Map',
                        style:
                            AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                          color: AppTheme.lightTheme.primaryColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 40.h,
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.cardColor,
              borderRadius: BorderRadius.circular(12),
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
                // Mock interactive map representation
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: AppTheme.lightTheme.colorScheme.outline
                            .withValues(alpha: 0.3),
                      ),
                    ),
                    child: Stack(
                      children: [
                        // Background farm layout
                        Center(
                          child: CustomImageWidget(
                            imageUrl:
                                "https://images.unsplash.com/photo-1574323347407-f5e1ad6d020b?w=400&h=300&fit=crop&crop=center",
                            height: 30.h,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        // Field overlays
                        Positioned(
                          top: 3.h,
                          left: 5.w,
                          child: _buildFieldOverlay("North A", 72, "optimal"),
                        ),
                        Positioned(
                          top: 3.h,
                          right: 5.w,
                          child: _buildFieldOverlay("North B", 45, "low"),
                        ),
                        Positioned(
                          bottom: 8.h,
                          left: 5.w,
                          child: _buildFieldOverlay("South", 85, "high"),
                        ),
                        Positioned(
                          bottom: 8.h,
                          right: 5.w,
                          child: _buildFieldOverlay("East", 68, "optimal"),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 2.h),
                // Legend
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildLegendItem("Low (<50%)", _getMoistureColor("low")),
                    _buildLegendItem(
                        "Optimal (50-80%)", _getMoistureColor("optimal")),
                    _buildLegendItem("High (>80%)", _getMoistureColor("high")),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 2.h),
          // Field details list
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: fieldData.length,
            itemBuilder: (context, index) {
              final field = fieldData[index];
              return _buildFieldCard(field);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFieldOverlay(String name, int moisture, String status) {
    return GestureDetector(
      onTap: () {
        // Handle field tap for detailed view
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
        decoration: BoxDecoration(
          color: _getMoistureColor(status).withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: Colors.white, width: 2),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              name,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 10,
              ),
            ),
            Text(
              '$moisture%',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 3.w,
          height: 1.h,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        SizedBox(width: 1.w),
        Text(
          label,
          style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
            color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildFieldCard(Map<String, dynamic> field) {
    final String fieldName = field["fieldName"];
    final int moisture = field["moisture"];
    final String size = field["size"];
    final String crop = field["crop"];
    final String status = field["status"];

    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _getMoistureColor(status).withValues(alpha: 0.3),
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.lightTheme.colorScheme.shadow,
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(3.w),
            decoration: BoxDecoration(
              color: _getMoistureColor(status).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: CustomIconWidget(
              iconName: 'grass',
              color: _getMoistureColor(status),
              size: 6.w,
            ),
          ),
          SizedBox(width: 4.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      fieldName,
                      style:
                          AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      '$moisture%',
                      style:
                          AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: _getMoistureColor(status),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 0.5.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '$crop • $size',
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 2.w, vertical: 0.5.h),
                      decoration: BoxDecoration(
                        color: _getMoistureColor(status).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        status.toUpperCase(),
                        style:
                            AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
                          color: _getMoistureColor(status),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getMoistureColor(String status) {
    switch (status.toLowerCase()) {
      case 'low':
        return AppTheme.lightTheme.colorScheme.error;
      case 'optimal':
        return const Color(0xFF10B981); // Green
      case 'high':
        return AppTheme.lightTheme.primaryColor;
      default:
        return AppTheme.lightTheme.colorScheme.onSurfaceVariant;
    }
  }
}