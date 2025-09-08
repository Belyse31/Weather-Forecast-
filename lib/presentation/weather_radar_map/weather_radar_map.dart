import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/location_details_sheet_widget.dart';
import './widgets/map_layer_controls_widget.dart';
import './widgets/radar_controls_widget.dart';
import './widgets/radar_legend_widget.dart';

class WeatherRadarMap extends StatefulWidget {
  const WeatherRadarMap({super.key});

  @override
  State<WeatherRadarMap> createState() => _WeatherRadarMapState();
}

class _WeatherRadarMapState extends State<WeatherRadarMap>
    with TickerProviderStateMixin {
  GoogleMapController? _mapController;
  Position? _currentPosition;
  bool _isLoading = true;
  bool _isPlaying = false;
  bool _showLegend = false;
  bool _showLocationSheet = false;

  // Animation controls
  late AnimationController _radarAnimationController;
  Timer? _animationTimer;
  double _currentTimeIndex = 0;
  final double _maxTimeIndex = 180; // 3 hours in minutes
  String _animationSpeed = '1x';

  // Layer toggles
  bool _showSatellite = false;
  bool _showTemperature = false;
  bool _showWind = false;
  bool _showWarnings = true;

  // Map data
  Set<Marker> _markers = {};
  Set<Polygon> _radarOverlays = {};
  Map<String, dynamic> _selectedLocationData = {};

  // Mock radar data for different time periods
  final List<Map<String, dynamic>> _radarTimeFrames = [
    {
      "time": -120,
      "intensity": 0.2,
      "coverage": [
        {
          "lat": 40.7128,
          "lng": -74.0060,
          "radius": 50000,
          "color": Color(0xFF00FF00)
        },
        {
          "lat": 40.7589,
          "lng": -73.9851,
          "radius": 30000,
          "color": Color(0xFF32CD32)
        },
      ]
    },
    {
      "time": -90,
      "intensity": 0.4,
      "coverage": [
        {
          "lat": 40.7128,
          "lng": -74.0060,
          "radius": 60000,
          "color": Color(0xFFFFFF00)
        },
        {
          "lat": 40.7589,
          "lng": -73.9851,
          "radius": 40000,
          "color": Color(0xFFFF8C00)
        },
        {
          "lat": 40.7282,
          "lng": -73.7949,
          "radius": 25000,
          "color": Color(0xFF00FF00)
        },
      ]
    },
    {
      "time": -60,
      "intensity": 0.6,
      "coverage": [
        {
          "lat": 40.7128,
          "lng": -74.0060,
          "radius": 70000,
          "color": Color(0xFFFF8C00)
        },
        {
          "lat": 40.7589,
          "lng": -73.9851,
          "radius": 50000,
          "color": Color(0xFFFF0000)
        },
        {
          "lat": 40.7282,
          "lng": -73.7949,
          "radius": 35000,
          "color": Color(0xFFFFFF00)
        },
        {
          "lat": 40.6892,
          "lng": -74.0445,
          "radius": 20000,
          "color": Color(0xFF32CD32)
        },
      ]
    },
    {
      "time": -30,
      "intensity": 0.8,
      "coverage": [
        {
          "lat": 40.7128,
          "lng": -74.0060,
          "radius": 80000,
          "color": Color(0xFFFF0000)
        },
        {
          "lat": 40.7589,
          "lng": -73.9851,
          "radius": 60000,
          "color": Color(0xFF8B00FF)
        },
        {
          "lat": 40.7282,
          "lng": -73.7949,
          "radius": 45000,
          "color": Color(0xFFFF8C00)
        },
        {
          "lat": 40.6892,
          "lng": -74.0445,
          "radius": 30000,
          "color": Color(0xFFFFFF00)
        },
        {
          "lat": 40.6782,
          "lng": -73.9442,
          "radius": 25000,
          "color": Color(0xFF00FF00)
        },
      ]
    },
    {
      "time": 0,
      "intensity": 1.0,
      "coverage": [
        {
          "lat": 40.7128,
          "lng": -74.0060,
          "radius": 90000,
          "color": Color(0xFF8B00FF)
        },
        {
          "lat": 40.7589,
          "lng": -73.9851,
          "radius": 70000,
          "color": Color(0xFFFF0000)
        },
        {
          "lat": 40.7282,
          "lng": -73.7949,
          "radius": 55000,
          "color": Color(0xFFFF8C00)
        },
        {
          "lat": 40.6892,
          "lng": -74.0445,
          "radius": 40000,
          "color": Color(0xFFFFFF00)
        },
        {
          "lat": 40.6782,
          "lng": -73.9442,
          "radius": 35000,
          "color": Color(0xFF32CD32)
        },
        {
          "lat": 40.8176,
          "lng": -73.7782,
          "radius": 20000,
          "color": Color(0xFF00FF00)
        },
      ]
    },
    {
      "time": 30,
      "intensity": 0.7,
      "coverage": [
        {
          "lat": 40.7128,
          "lng": -74.0060,
          "radius": 75000,
          "color": Color(0xFFFF0000)
        },
        {
          "lat": 40.7589,
          "lng": -73.9851,
          "radius": 55000,
          "color": Color(0xFFFF8C00)
        },
        {
          "lat": 40.7282,
          "lng": -73.7949,
          "radius": 40000,
          "color": Color(0xFFFFFF00)
        },
        {
          "lat": 40.6892,
          "lng": -74.0445,
          "radius": 30000,
          "color": Color(0xFF32CD32)
        },
        {
          "lat": 40.8176,
          "lng": -73.7782,
          "radius": 35000,
          "color": Color(0xFF00FF00)
        },
      ]
    },
    {
      "time": 60,
      "intensity": 0.3,
      "coverage": [
        {
          "lat": 40.7128,
          "lng": -74.0060,
          "radius": 45000,
          "color": Color(0xFFFFFF00)
        },
        {
          "lat": 40.7589,
          "lng": -73.9851,
          "radius": 30000,
          "color": Color(0xFF32CD32)
        },
        {
          "lat": 40.8176,
          "lng": -73.7782,
          "radius": 25000,
          "color": Color(0xFF00FF00)
        },
      ]
    },
  ];

  @override
  void initState() {
    super.initState();
    _radarAnimationController = AnimationController(
      duration: Duration(milliseconds: 500),
      vsync: this,
    );
    _initializeMap();
  }

  @override
  void dispose() {
    _radarAnimationController.dispose();
    _animationTimer?.cancel();
    super.dispose();
  }

  Future<void> _initializeMap() async {
    try {
      await _requestLocationPermission();
      await _getCurrentLocation();
      _updateRadarOverlay();
      setState(() {
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _requestLocationPermission() async {
    if (kIsWeb) return;

    final status = await Permission.location.request();
    if (!status.isGranted) {
      throw Exception('Location permission denied');
    }
  }

  Future<void> _getCurrentLocation() async {
    try {
      if (kIsWeb) {
        // Use default location for web
        _currentPosition = Position(
          latitude: 40.7128,
          longitude: -74.0060,
          timestamp: DateTime.now(),
          accuracy: 0,
          altitude: 0,
          altitudeAccuracy: 0,
          heading: 0,
          headingAccuracy: 0,
          speed: 0,
          speedAccuracy: 0,
        );
      } else {
        _currentPosition = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
        );
      }

      _markers.add(
        Marker(
          markerId: MarkerId('current_location'),
          position:
              LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
          infoWindow: InfoWindow(title: 'Your Location'),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
        ),
      );
    } catch (e) {
      // Use default location if GPS fails
      _currentPosition = Position(
        latitude: 40.7128,
        longitude: -74.0060,
        timestamp: DateTime.now(),
        accuracy: 0,
        altitude: 0,
        altitudeAccuracy: 0,
        heading: 0,
        headingAccuracy: 0,
        speed: 0,
        speedAccuracy: 0,
      );
    }
  }

  void _updateRadarOverlay() {
    final timeIndex = _currentTimeIndex.round();
    final frameIndex =
        ((timeIndex + 120) / 30).clamp(0, _radarTimeFrames.length - 1).toInt();
    final frame = _radarTimeFrames[frameIndex];

    _radarOverlays.clear();

    final coverage = frame['coverage'] as List<Map<String, dynamic>>;
    for (int i = 0; i < coverage.length; i++) {
      final area = coverage[i];
      final center = LatLng(area['lat'] as double, area['lng'] as double);
      final radius = area['radius'] as int;
      final color = (area['color'] as Color).withValues(alpha: 0.4);

      // Create circular polygon for radar coverage
      final points = _createCirclePoints(center, radius.toDouble());

      _radarOverlays.add(
        Polygon(
          polygonId: PolygonId('radar_$i'),
          points: points,
          fillColor: color,
          strokeColor: color.withValues(alpha: 0.8),
          strokeWidth: 1,
        ),
      );
    }
  }

  List<LatLng> _createCirclePoints(LatLng center, double radiusInMeters) {
    final points = <LatLng>[];
    const int numPoints = 32;
    const double earthRadius = 6371000; // Earth's radius in meters

    for (int i = 0; i < numPoints; i++) {
      final double angle = (i * 2 * pi) / numPoints;
      final double deltaLat = (radiusInMeters * cos(angle)) / earthRadius;
      final double deltaLng = (radiusInMeters * sin(angle)) /
          (earthRadius * cos(center.latitude * pi / 180));

      final double lat = center.latitude + (deltaLat * 180 / pi);
      final double lng = center.longitude + (deltaLng * 180 / pi);

      points.add(LatLng(lat, lng));
    }

    return points;
  }

  void _onMapCreated(GoogleMapController controller) {
    _mapController = controller;
    if (_currentPosition != null) {
      _mapController!.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target:
                LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
            zoom: 10.0,
          ),
        ),
      );
    }
  }

  void _onMapTap(LatLng position) {
    _selectedLocationData = {
      'latitude': position.latitude,
      'longitude': position.longitude,
      'address':
          'Lat: ${position.latitude.toStringAsFixed(4)}, Lng: ${position.longitude.toStringAsFixed(4)}',
      'precipitation': (Random().nextDouble() * 15).toStringAsFixed(1),
      'temperature': (15 + Random().nextInt(20)).toString(),
      'windSpeed': (Random().nextInt(25) + 5).toString(),
      'visibility': (5 + Random().nextInt(15)).toString(),
    };

    setState(() {
      _showLocationSheet = true;
    });
  }

  void _togglePlayPause() {
    setState(() {
      _isPlaying = !_isPlaying;
    });

    if (_isPlaying) {
      _startAnimation();
    } else {
      _stopAnimation();
    }
  }

  void _startAnimation() {
    final speed = _getAnimationSpeed();
    _animationTimer =
        Timer.periodic(Duration(milliseconds: (1000 / speed).round()), (timer) {
      setState(() {
        _currentTimeIndex = (_currentTimeIndex + 1) % _maxTimeIndex;
        _updateRadarOverlay();
      });
    });
  }

  void _stopAnimation() {
    _animationTimer?.cancel();
  }

  double _getAnimationSpeed() {
    switch (_animationSpeed) {
      case '0.5x':
        return 0.5;
      case '2x':
        return 2.0;
      case '4x':
        return 4.0;
      default:
        return 1.0;
    }
  }

  void _toggleSpeed() {
    setState(() {
      switch (_animationSpeed) {
        case '1x':
          _animationSpeed = '2x';
          break;
        case '2x':
          _animationSpeed = '4x';
          break;
        case '4x':
          _animationSpeed = '0.5x';
          break;
        default:
          _animationSpeed = '1x';
      }
    });

    if (_isPlaying) {
      _stopAnimation();
      _startAnimation();
    }
  }

  void _onTimeChanged(double value) {
    setState(() {
      _currentTimeIndex = value;
      _updateRadarOverlay();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Map
          _isLoading
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(
                        color: AppTheme.lightTheme.colorScheme.primary,
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        'Loading radar map...',
                        style: AppTheme.lightTheme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                )
              : GoogleMap(
                  onMapCreated: _onMapCreated,
                  onTap: _onMapTap,
                  initialCameraPosition: CameraPosition(
                    target: _currentPosition != null
                        ? LatLng(_currentPosition!.latitude,
                            _currentPosition!.longitude)
                        : LatLng(40.7128, -74.0060),
                    zoom: 10.0,
                  ),
                  markers: _markers,
                  polygons: _radarOverlays,
                  mapType: _showSatellite ? MapType.satellite : MapType.normal,
                  myLocationEnabled: !kIsWeb,
                  myLocationButtonEnabled: false,
                  zoomControlsEnabled: false,
                  mapToolbarEnabled: false,
                ),

          // Close button
          Positioned(
            top: 6.h,
            left: 4.w,
            child: SafeArea(
              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme.lightTheme.colorScheme.surface
                      .withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.lightTheme.colorScheme.shadow,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: CustomIconWidget(
                    iconName: 'close',
                    color: AppTheme.lightTheme.colorScheme.onSurface,
                    size: 24,
                  ),
                ),
              ),
            ),
          ),

          // Legend toggle button
          Positioned(
            top: 6.h,
            right: 4.w,
            child: SafeArea(
              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme.lightTheme.colorScheme.surface
                      .withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.lightTheme.colorScheme.shadow,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: IconButton(
                  onPressed: () => setState(() => _showLegend = !_showLegend),
                  icon: CustomIconWidget(
                    iconName: _showLegend ? 'legend_toggle' : 'info',
                    color: _showLegend
                        ? AppTheme.lightTheme.colorScheme.primary
                        : AppTheme.lightTheme.colorScheme.onSurface,
                    size: 24,
                  ),
                ),
              ),
            ),
          ),

          // Layer controls
          MapLayerControlsWidget(
            showSatellite: _showSatellite,
            showTemperature: _showTemperature,
            showWind: _showWind,
            showWarnings: _showWarnings,
            onSatelliteToggle: (value) =>
                setState(() => _showSatellite = value),
            onTemperatureToggle: (value) =>
                setState(() => _showTemperature = value),
            onWindToggle: (value) => setState(() => _showWind = value),
            onWarningsToggle: (value) => setState(() => _showWarnings = value),
          ),

          // Legend
          if (_showLegend)
            Positioned(
              bottom: 25.h,
              left: 0,
              right: 0,
              child: RadarLegendWidget(),
            ),

          // Radar controls
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: RadarControlsWidget(
              isPlaying: _isPlaying,
              currentTime: _currentTimeIndex,
              maxTime: _maxTimeIndex,
              onPlayPause: _togglePlayPause,
              onTimeChanged: _onTimeChanged,
              onSpeedToggle: _toggleSpeed,
              speedLabel: _animationSpeed,
            ),
          ),

          // Location details sheet
          if (_showLocationSheet)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: LocationDetailsSheetWidget(
                locationData: _selectedLocationData,
                onClose: () => setState(() => _showLocationSheet = false),
                onShareLocation: () {
                  // Share location functionality
                  setState(() => _showLocationSheet = false);
                },
                onSetAlert: () {
                  // Set precipitation alert functionality
                  Navigator.pushNamed(context, '/smart-notifications-settings');
                },
                onViewForecast: () {
                  // View forecast functionality
                  Navigator.pushNamed(context, '/7-day-weather-forecast');
                },
              ),
            ),
        ],
      ),
    );
  }
}
