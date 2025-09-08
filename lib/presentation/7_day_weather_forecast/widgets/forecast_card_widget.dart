import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ForecastCardWidget extends StatefulWidget {
  final Map<String, dynamic> forecastData;
  final bool isExpanded;
  final VoidCallback onTap;
  final VoidCallback onSetReminder;
  final VoidCallback onShareForecast;
  final VoidCallback onAddToCalendar;

  const ForecastCardWidget({
    Key? key,
    required this.forecastData,
    required this.isExpanded,
    required this.onTap,
    required this.onSetReminder,
    required this.onShareForecast,
    required this.onAddToCalendar,
  }) : super(key: key);

  @override
  State<ForecastCardWidget> createState() => _ForecastCardWidgetState();
}

class _ForecastCardWidgetState extends State<ForecastCardWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _expandAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _expandAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
  }

  @override
  void didUpdateWidget(ForecastCardWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isExpanded != oldWidget.isExpanded) {
      if (widget.isExpanded) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      elevation: widget.isExpanded ? 4 : 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: widget.onTap,
        borderRadius: BorderRadius.circular(12),
        child: Column(
          children: [
            _buildMainCard(),
            AnimatedBuilder(
              animation: _expandAnimation,
              builder: (context, child) {
                return SizeTransition(
                  sizeFactor: _expandAnimation,
                  child: child,
                );
              },
              child: widget.isExpanded ? _buildExpandedContent() : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMainCard() {
    return Padding(
      padding: EdgeInsets.all(4.w),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.forecastData['day'] as String? ?? '',
                  style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 0.5.h),
                Text(
                  widget.forecastData['date'] as String? ?? '',
                  style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Center(
              child: CustomImageWidget(
                imageUrl: widget.forecastData['weatherIcon'] as String? ?? '',
                width: 12.w,
                height: 6.h,
                fit: BoxFit.contain,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      '${widget.forecastData['highTemp']}°',
                      style:
                          AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      '${widget.forecastData['lowTemp']}°',
                      style:
                          AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 0.5.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    CustomIconWidget(
                      iconName: 'water_drop',
                      size: 4.w,
                      color: AppTheme.lightTheme.colorScheme.primary,
                    ),
                    SizedBox(width: 1.w),
                    Text(
                      '${widget.forecastData['precipitation']}%',
                      style: AppTheme.lightTheme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(width: 2.w),
          CustomIconWidget(
            iconName: widget.isExpanded ? 'expand_less' : 'expand_more',
            size: 6.w,
            color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }

  Widget _buildExpandedContent() {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surfaceContainerHighest,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(12),
          bottomRight: Radius.circular(12),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildWeatherDescription(),
          SizedBox(height: 2.h),
          _buildHourlyForecast(),
          SizedBox(height: 2.h),
          _buildDetailedConditions(),
          SizedBox(height: 2.h),
          _buildSunriseSunset(),
          SizedBox(height: 2.h),
          _buildActivitySuggestions(),
          SizedBox(height: 2.h),
          _buildActionButtons(),
        ],
      ),
    );
  }

  Widget _buildWeatherDescription() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Weather Description',
          style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 1.h),
        Text(
          widget.forecastData['description'] as String? ?? '',
          style: AppTheme.lightTheme.textTheme.bodyMedium,
        ),
      ],
    );
  }

  Widget _buildHourlyForecast() {
    final hourlyData = widget.forecastData['hourlyForecast'] as List? ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Hourly Forecast',
          style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 1.h),
        SizedBox(
          height: 12.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: hourlyData.length,
            itemBuilder: (context, index) {
              final hourData = hourlyData[index] as Map<String, dynamic>;
              return Container(
                width: 20.w,
                margin: EdgeInsets.only(right: 3.w),
                child: Column(
                  children: [
                    Text(
                      hourData['time'] as String? ?? '',
                      style: AppTheme.lightTheme.textTheme.bodySmall,
                    ),
                    SizedBox(height: 1.h),
                    CustomImageWidget(
                      imageUrl: hourData['icon'] as String? ?? '',
                      width: 8.w,
                      height: 4.h,
                      fit: BoxFit.contain,
                    ),
                    SizedBox(height: 1.h),
                    Text(
                      '${hourData['temp']}°',
                      style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 0.5.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomIconWidget(
                          iconName: 'water_drop',
                          size: 3.w,
                          color: AppTheme.lightTheme.colorScheme.primary,
                        ),
                        SizedBox(width: 0.5.w),
                        Text(
                          '${hourData['precipitation']}%',
                          style: AppTheme.lightTheme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildDetailedConditions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Detailed Conditions',
          style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 1.h),
        Row(
          children: [
            Expanded(
              child: _buildConditionItem(
                'humidity',
                'Humidity',
                '${widget.forecastData['humidity']}%',
              ),
            ),
            Expanded(
              child: _buildConditionItem(
                'air',
                'Wind',
                '${widget.forecastData['windSpeed']} mph',
              ),
            ),
            Expanded(
              child: _buildConditionItem(
                'speed',
                'Pressure',
                '${widget.forecastData['pressure']} mb',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildConditionItem(String iconName, String label, String value) {
    return Column(
      children: [
        CustomIconWidget(
          iconName: iconName,
          size: 6.w,
          color: AppTheme.lightTheme.colorScheme.primary,
        ),
        SizedBox(height: 0.5.h),
        Text(
          label,
          style: AppTheme.lightTheme.textTheme.bodySmall,
        ),
        SizedBox(height: 0.5.h),
        Text(
          value,
          style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildSunriseSunset() {
    return Row(
      children: [
        Expanded(
          child: Row(
            children: [
              CustomIconWidget(
                iconName: 'wb_sunny',
                size: 5.w,
                color: Colors.orange,
              ),
              SizedBox(width: 2.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Sunrise',
                    style: AppTheme.lightTheme.textTheme.bodySmall,
                  ),
                  Text(
                    widget.forecastData['sunrise'] as String? ?? '',
                    style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: Row(
            children: [
              CustomIconWidget(
                iconName: 'nights_stay',
                size: 5.w,
                color: Colors.indigo,
              ),
              SizedBox(width: 2.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Sunset',
                    style: AppTheme.lightTheme.textTheme.bodySmall,
                  ),
                  Text(
                    widget.forecastData['sunset'] as String? ?? '',
                    style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActivitySuggestions() {
    final suggestions =
        widget.forecastData['activitySuggestions'] as List? ?? [];
    final outfitRecommendation =
        widget.forecastData['outfitRecommendation'] as String? ?? '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Plan Activities',
          style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 1.h),
        if (suggestions.isNotEmpty)
          Wrap(
            spacing: 2.w,
            runSpacing: 1.h,
            children: (suggestions).map((suggestion) {
              return Container(
                padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.5.h),
                decoration: BoxDecoration(
                  color: AppTheme.lightTheme.colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  suggestion as String,
                  style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.onPrimaryContainer,
                  ),
                ),
              );
            }).toList(),
          ),
        if (outfitRecommendation.isNotEmpty) ...[
          SizedBox(height: 1.h),
          Row(
            children: [
              CustomIconWidget(
                iconName: 'checkroom',
                size: 4.w,
                color: AppTheme.lightTheme.colorScheme.secondary,
              ),
              SizedBox(width: 2.w),
              Expanded(
                child: Text(
                  outfitRecommendation,
                  style: AppTheme.lightTheme.textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: widget.onSetReminder,
            icon: CustomIconWidget(
              iconName: 'alarm',
              size: 4.w,
              color: AppTheme.lightTheme.colorScheme.primary,
            ),
            label: Text('Reminder'),
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 1.h),
            ),
          ),
        ),
        SizedBox(width: 2.w),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: widget.onShareForecast,
            icon: CustomIconWidget(
              iconName: 'share',
              size: 4.w,
              color: AppTheme.lightTheme.colorScheme.primary,
            ),
            label: Text('Share'),
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 1.h),
            ),
          ),
        ),
        SizedBox(width: 2.w),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: widget.onAddToCalendar,
            icon: CustomIconWidget(
              iconName: 'event',
              size: 4.w,
              color: AppTheme.lightTheme.colorScheme.primary,
            ),
            label: Text('Calendar'),
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 1.h),
            ),
          ),
        ),
      ],
    );
  }
}
