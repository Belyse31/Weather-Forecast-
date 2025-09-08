import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ForecastImpactAssessmentWidget extends StatelessWidget {
  final Map<String, dynamic> forecastData;

  const ForecastImpactAssessmentWidget({
    Key? key,
    required this.forecastData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final tomorrowPrediction = forecastData["tomorrowPrediction"] as String;
    final confidence = forecastData["confidence"] as String;
    final factors = List<String>.from(forecastData["factors"]);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.h),
            child: Text(
              'Forecast Impact Assessment',
              style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          // Tomorrow's Prediction Card
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: _getPredictionColor(tomorrowPrediction)
                  .withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _getPredictionColor(tomorrowPrediction)
                    .withValues(alpha: 0.3),
              ),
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.all(3.w),
                      decoration: BoxDecoration(
                        color: _getPredictionColor(tomorrowPrediction),
                        shape: BoxShape.circle,
                      ),
                      child: CustomIconWidget(
                        iconName: _getPredictionIcon(tomorrowPrediction),
                        color: Colors.white,
                        size: 8.w,
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Tomorrow's Prediction",
                          style: AppTheme.lightTheme.textTheme.bodyMedium
                              ?.copyWith(
                            color: AppTheme
                                .lightTheme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        Text(
                          _getPredictionLabel(tomorrowPrediction),
                          style: AppTheme.lightTheme.textTheme.titleLarge
                              ?.copyWith(
                            color: _getPredictionColor(tomorrowPrediction),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 2.h),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(3.w),
                  decoration: BoxDecoration(
                    color: AppTheme.lightTheme.cardColor,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: AppTheme.lightTheme.colorScheme.outline
                          .withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Confidence Level',
                        style:
                            AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 2.w, vertical: 0.5.h),
                        decoration: BoxDecoration(
                          color: _getConfidenceColor(confidence)
                              .withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          confidence.toUpperCase(),
                          style: AppTheme.lightTheme.textTheme.labelMedium
                              ?.copyWith(
                            color: _getConfidenceColor(confidence),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 2.h),
          // Factors Card
          Container(
            width: double.infinity,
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
                      iconName: 'analytics',
                      color: AppTheme.lightTheme.primaryColor,
                      size: 5.w,
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      'Key Weather Factors',
                      style:
                          AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 2.h),
                ...factors.map((factor) => _buildFactorItem(factor)).toList(),
              ],
            ),
          ),
          SizedBox(height: 2.h),
          // 5-Day School Operations Outlook
          _build5DayOutlook(),
        ],
      ),
    );
  }

  Widget _buildFactorItem(String factor) {
    return Container(
      margin: EdgeInsets.only(bottom: 1.h),
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.primaryColor.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppTheme.lightTheme.primaryColor.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 1.w,
            height: 1.w,
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.primaryColor,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Text(
              factor,
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _build5DayOutlook() {
    final List<Map<String, dynamic>> outlook = [
      {"day": "Today", "status": "normal", "note": "Clear conditions"},
      {"day": "Tomorrow", "status": "normal", "note": "Light clouds"},
      {"day": "Wednesday", "status": "watch", "note": "Possible rain"},
      {"day": "Thursday", "status": "normal", "note": "Sunny"},
      {"day": "Friday", "status": "normal", "note": "Partly cloudy"},
    ];

    return Container(
      width: double.infinity,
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
                iconName: 'calendar_view_week',
                color: AppTheme.lightTheme.primaryColor,
                size: 5.w,
              ),
              SizedBox(width: 2.w),
              Text(
                '5-Day School Operations Outlook',
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          ...outlook
              .map((day) => _buildDayOutlook(
                    day: day["day"] as String,
                    status: day["status"] as String,
                    note: day["note"] as String,
                  ))
              .toList(),
        ],
      ),
    );
  }

  Widget _buildDayOutlook({
    required String day,
    required String status,
    required String note,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 1.h),
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: _getPredictionColor(status).withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: _getPredictionColor(status).withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 20.w,
            child: Text(
              day,
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
            decoration: BoxDecoration(
              color: _getPredictionColor(status).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              _getPredictionLabel(status),
              style: AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
                color: _getPredictionColor(status),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(width: 2.w),
          Expanded(
            child: Text(
              note,
              style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getPredictionColor(String prediction) {
    switch (prediction.toLowerCase()) {
      case 'closure':
        return AppTheme.lightTheme.colorScheme.error;
      case 'watch':
        return const Color(0xFFF59E0B); // Amber
      case 'delay':
        return const Color(0xFF8B5CF6); // Purple
      case 'normal':
      default:
        return const Color(0xFF10B981); // Green
    }
  }

  String _getPredictionIcon(String prediction) {
    switch (prediction.toLowerCase()) {
      case 'closure':
        return 'close';
      case 'watch':
        return 'visibility';
      case 'delay':
        return 'schedule';
      case 'normal':
      default:
        return 'check_circle';
    }
  }

  String _getPredictionLabel(String prediction) {
    switch (prediction.toLowerCase()) {
      case 'closure':
        return 'CLOSURE LIKELY';
      case 'watch':
        return 'WATCH';
      case 'delay':
        return 'DELAY POSSIBLE';
      case 'normal':
      default:
        return 'NORMAL OPERATIONS';
    }
  }

  Color _getConfidenceColor(String confidence) {
    switch (confidence.toLowerCase()) {
      case 'high':
        return const Color(0xFF10B981); // Green
      case 'medium':
        return const Color(0xFFF59E0B); // Amber
      case 'low':
        return AppTheme.lightTheme.colorScheme.error;
      default:
        return AppTheme.lightTheme.colorScheme.onSurfaceVariant;
    }
  }
}
