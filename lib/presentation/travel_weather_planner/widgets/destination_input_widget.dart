import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class DestinationInputWidget extends StatefulWidget {
  final List<Map<String, dynamic>> destinations;
  final Function(List<Map<String, dynamic>>) onDestinationsChanged;

  const DestinationInputWidget({
    Key? key,
    required this.destinations,
    required this.onDestinationsChanged,
  }) : super(key: key);

  @override
  State<DestinationInputWidget> createState() => _DestinationInputWidgetState();
}

class _DestinationInputWidgetState extends State<DestinationInputWidget> {
  final TextEditingController _searchController = TextEditingController();
  final List<String> _popularDestinations = [
    'Paris, France',
    'Tokyo, Japan',
    'New York, USA',
    'London, UK',
    'Sydney, Australia',
    'Rome, Italy',
    'Barcelona, Spain',
    'Amsterdam, Netherlands',
  ];

  List<String> _filteredDestinations = [];
  bool _showSuggestions = false;

  @override
  void initState() {
    super.initState();
    _filteredDestinations = _popularDestinations;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterDestinations(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredDestinations = _popularDestinations;
        _showSuggestions = false;
      } else {
        _filteredDestinations = _popularDestinations
            .where((destination) =>
                destination.toLowerCase().contains(query.toLowerCase()))
            .toList();
        _showSuggestions = true;
      }
    });
  }

  void _addDestination(String destination) {
    if (widget.destinations.any((d) => d['destination'] == destination)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Destination already added",
            style: AppTheme.lightTheme.snackBarTheme.contentTextStyle,
          ),
        ),
      );
      return;
    }

    final newDestination = {
      'destination': destination,
      'temperature': 20 + (destination.hashCode % 15),
      'high': 25 + (destination.hashCode % 10),
      'low': 15 + (destination.hashCode % 8),
      'precipitation': 20 + (destination.hashCode % 60),
      'humidity': 50 + (destination.hashCode % 30),
      'windSpeed': 5 + (destination.hashCode % 15),
      'condition': [
        'Sunny',
        'Partly Cloudy',
        'Light Rain'
      ][destination.hashCode % 3],
      'optimalTiming': [
        'Excellent for sightseeing',
        'Good for outdoor activities',
        'Consider indoor activities'
      ][destination.hashCode % 3],
      'flightRisk': ['Low', 'Medium', 'High'][destination.hashCode % 3],
      'drivingConditions': [
        'Excellent',
        'Good',
        'Moderate'
      ][destination.hashCode % 3],
      'icon':
          'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=100&h=100&fit=crop&crop=center',
    };

    final updatedDestinations = [...widget.destinations, newDestination];
    widget.onDestinationsChanged(updatedDestinations);

    _searchController.clear();
    setState(() {
      _showSuggestions = false;
      _filteredDestinations = _popularDestinations;
    });
  }

  void _removeDestination(int index) {
    final updatedDestinations = [...widget.destinations];
    updatedDestinations.removeAt(index);
    widget.onDestinationsChanged(updatedDestinations);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Destinations",
            style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2.h),
          // Search Input
          Container(
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.cardColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppTheme.lightTheme.colorScheme.outline
                    .withValues(alpha: 0.3),
              ),
            ),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: "Search destinations...",
                hintStyle: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                ),
                prefixIcon: Icon(
                  Icons.search,
                  color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                  size: 6.w,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 4.w,
                  vertical: 2.h,
                ),
              ),
              onChanged: _filterDestinations,
              onTap: () {
                setState(() {
                  _showSuggestions = true;
                });
              },
            ),
          ),
          // Suggestions
          if (_showSuggestions) ...[
            SizedBox(height: 1.h),
            Container(
              constraints: BoxConstraints(maxHeight: 30.h),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.cardColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppTheme.lightTheme.colorScheme.outline
                      .withValues(alpha: 0.3),
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.lightTheme.colorScheme.shadow
                        .withValues(alpha: 0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: _filteredDestinations.length,
                itemBuilder: (context, index) {
                  final destination = _filteredDestinations[index];
                  return ListTile(
                    leading: CustomIconWidget(
                      iconName: 'location_on',
                      color: AppTheme.lightTheme.primaryColor,
                      size: 5.w,
                    ),
                    title: Text(
                      destination,
                      style: AppTheme.lightTheme.textTheme.titleSmall,
                    ),
                    onTap: () => _addDestination(destination),
                  );
                },
              ),
            ),
          ],
          // Selected Destinations
          if (widget.destinations.isNotEmpty) ...[
            SizedBox(height: 2.h),
            Text(
              "Selected Destinations",
              style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              ),
            ),
            SizedBox(height: 1.h),
            ...widget.destinations.asMap().entries.map((entry) {
              final index = entry.key;
              final destination = entry.value;
              return Container(
                margin: EdgeInsets.only(bottom: 1.h),
                padding: EdgeInsets.all(3.w),
                decoration: BoxDecoration(
                  color:
                      AppTheme.lightTheme.primaryColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color:
                        AppTheme.lightTheme.primaryColor.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'location_on',
                      color: AppTheme.lightTheme.primaryColor,
                      size: 5.w,
                    ),
                    SizedBox(width: 3.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            destination['destination'] as String,
                            style: AppTheme.lightTheme.textTheme.titleSmall
                                ?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            "${destination['temperature']}°C • ${destination['condition']}",
                            style: AppTheme.lightTheme.textTheme.bodySmall
                                ?.copyWith(
                              color: AppTheme
                                  .lightTheme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: CustomIconWidget(
                        iconName: 'close',
                        color: AppTheme.lightTheme.colorScheme.error,
                        size: 5.w,
                      ),
                      onPressed: () => _removeDestination(index),
                    ),
                  ],
                ),
              );
            }).toList(),
          ],
          // Popular Destinations
          if (!_showSuggestions && widget.destinations.isEmpty) ...[
            SizedBox(height: 2.h),
            Text(
              "Popular Destinations",
              style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              ),
            ),
            SizedBox(height: 1.h),
            Wrap(
              spacing: 2.w,
              runSpacing: 1.h,
              children: _popularDestinations.map((destination) {
                return InkWell(
                  onTap: () => _addDestination(destination),
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 4.w,
                      vertical: 1.h,
                    ),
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
                        Text(
                          destination,
                          style:
                              AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                            color: AppTheme.lightTheme.colorScheme.secondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(width: 1.w),
                        CustomIconWidget(
                          iconName: 'add',
                          color: AppTheme.lightTheme.colorScheme.secondary,
                          size: 4.w,
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ],
      ),
    );
  }
}
