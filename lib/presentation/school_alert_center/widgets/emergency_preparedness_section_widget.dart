import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class EmergencyPreparednessSection extends StatelessWidget {
  const EmergencyPreparednessSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomIconWidget(
                iconName: 'emergency',
                color: AppTheme.lightTheme.colorScheme.error,
                size: 5.w,
              ),
              SizedBox(width: 2.w),
              Text(
                'Emergency Preparedness',
                style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 3.h),
          _buildPreparednessCard(
            title: 'Weather Safety Guidelines',
            description: 'Essential safety protocols for severe weather events',
            icon: 'safety_check',
            color: AppTheme.lightTheme.primaryColor,
            onTap: () {},
          ),
          _buildPreparednessCard(
            title: 'Evacuation Procedures',
            description:
                'Step-by-step evacuation plans for different scenarios',
            icon: 'exit_to_app',
            color: const Color(0xFFF59E0B), // Amber
            onTap: () {},
          ),
          _buildPreparednessCard(
            title: 'Parent Pickup Protocols',
            description:
                'Guidelines for safe student pickup during emergencies',
            icon: 'directions_car',
            color: const Color(0xFF10B981), // Green
            onTap: () {},
          ),
          _buildPreparednessCard(
            title: 'Emergency Kit Checklist',
            description: 'Recommended items for home emergency preparedness',
            icon: 'inventory',
            color: const Color(0xFF8B5CF6), // Purple
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildPreparednessCard({
    required String title,
    required String description,
    required String icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: EdgeInsets.all(3.w),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: color.withValues(alpha: 0.2),
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(2.w),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: CustomIconWidget(
                  iconName: icon,
                  color: color,
                  size: 5.w,
                ),
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: color,
                      ),
                    ),
                    SizedBox(height: 0.5.h),
                    Text(
                      description,
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              CustomIconWidget(
                iconName: 'arrow_forward_ios',
                color: color,
                size: 4.w,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
