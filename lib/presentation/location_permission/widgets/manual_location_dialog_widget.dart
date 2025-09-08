import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ManualLocationDialogWidget extends StatefulWidget {
  final Function(String) onLocationSelected;

  const ManualLocationDialogWidget({
    Key? key,
    required this.onLocationSelected,
  }) : super(key: key);

  @override
  State<ManualLocationDialogWidget> createState() =>
      _ManualLocationDialogWidgetState();
}

class _ManualLocationDialogWidgetState
    extends State<ManualLocationDialogWidget> {
  final TextEditingController _locationController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  bool _isSearching = false;

  // Mock location suggestions for demonstration
  final List<Map<String, dynamic>> _locationSuggestions = [
    {
      'name': 'New York, NY',
      'country': 'United States',
      'coordinates': '40.7128, -74.0060',
    },
    {
      'name': 'Los Angeles, CA',
      'country': 'United States',
      'coordinates': '34.0522, -118.2437',
    },
    {
      'name': 'Chicago, IL',
      'country': 'United States',
      'coordinates': '41.8781, -87.6298',
    },
    {
      'name': 'Miami, FL',
      'country': 'United States',
      'coordinates': '25.7617, -80.1918',
    },
    {
      'name': 'Seattle, WA',
      'country': 'United States',
      'coordinates': '47.6062, -122.3321',
    },
  ];

  List<Map<String, dynamic>> _filteredSuggestions = [];

  @override
  void initState() {
    super.initState();
    _filteredSuggestions = _locationSuggestions;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _locationController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _filterSuggestions(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredSuggestions = _locationSuggestions;
      } else {
        _filteredSuggestions = _locationSuggestions
            .where((location) =>
                (location['name'] as String)
                    .toLowerCase()
                    .contains(query.toLowerCase()) ||
                (location['country'] as String)
                    .toLowerCase()
                    .contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppTheme.lightTheme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: 70.h,
          maxWidth: 90.w,
        ),
        padding: EdgeInsets.all(6.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Enter Your Location',
                    style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppTheme.lightTheme.colorScheme.onSurface,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: CustomIconWidget(
                    iconName: 'close',
                    color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                    size: 5.w,
                  ),
                ),
              ],
            ),
            SizedBox(height: 2.h),
            // Search input
            TextField(
              controller: _locationController,
              focusNode: _focusNode,
              decoration: InputDecoration(
                hintText: 'Search city or zip code...',
                prefixIcon: Padding(
                  padding: EdgeInsets.all(3.w),
                  child: CustomIconWidget(
                    iconName: 'search',
                    color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                    size: 5.w,
                  ),
                ),
                suffixIcon: _locationController.text.isNotEmpty
                    ? IconButton(
                        onPressed: () {
                          _locationController.clear();
                          _filterSuggestions('');
                        },
                        icon: CustomIconWidget(
                          iconName: 'clear',
                          color:
                              AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                          size: 4.w,
                        ),
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: AppTheme.lightTheme.colorScheme.outline,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: AppTheme.lightTheme.colorScheme.primary,
                    width: 2,
                  ),
                ),
              ),
              onChanged: _filterSuggestions,
              textInputAction: TextInputAction.search,
              onSubmitted: (value) {
                if (value.trim().isNotEmpty) {
                  widget.onLocationSelected(value.trim());
                  Navigator.of(context).pop();
                }
              },
            ),
            SizedBox(height: 2.h),
            // Suggestions list
            if (_filteredSuggestions.isNotEmpty) ...[
              Text(
                'Suggestions',
                style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 1.h),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: _filteredSuggestions.length,
                  separatorBuilder: (context, index) => Divider(
                    color: AppTheme.lightTheme.colorScheme.outline
                        .withValues(alpha: 0.3),
                    height: 1,
                  ),
                  itemBuilder: (context, index) {
                    final location = _filteredSuggestions[index];
                    return ListTile(
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 2.w, vertical: 0.5.h),
                      leading: CustomIconWidget(
                        iconName: 'location_city',
                        color: AppTheme.lightTheme.colorScheme.primary,
                        size: 5.w,
                      ),
                      title: Text(
                        location['name'] as String,
                        style:
                            AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: AppTheme.lightTheme.colorScheme.onSurface,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Text(
                        location['country'] as String,
                        style:
                            AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                          color:
                              AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      onTap: () {
                        widget.onLocationSelected(location['name'] as String);
                        Navigator.of(context).pop();
                      },
                    );
                  },
                ),
              ),
            ] else if (_locationController.text.isNotEmpty) ...[
              Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 4.h),
                  child: Column(
                    children: [
                      CustomIconWidget(
                        iconName: 'search_off',
                        color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                        size: 8.w,
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        'No locations found',
                        style:
                            AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                          color:
                              AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
