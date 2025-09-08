import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoAnimationController;
  late AnimationController _backgroundAnimationController;
  late Animation<double> _logoFadeAnimation;
  late Animation<double> _logoScaleAnimation;
  late Animation<Color?> _backgroundColorAnimation;

  bool _isInitializing = true;
  String _initializationStatus = 'Initializing weather services...';
  double _initializationProgress = 0.0;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _startInitialization();
  }

  void _setupAnimations() {
    // Logo animation controller
    _logoAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    // Background animation controller
    _backgroundAnimationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    // Logo fade animation
    _logoFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoAnimationController,
      curve: const Interval(0.0, 0.8, curve: Curves.easeInOut),
    ));

    // Logo scale animation
    _logoScaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoAnimationController,
      curve: const Interval(0.2, 1.0, curve: Curves.elasticOut),
    ));

    // Background color animation (sunrise to sunset gradient)
    _backgroundColorAnimation = ColorTween(
      begin: const Color(0xFFFF7B7B), // Sunrise pink
      end: const Color(0xFF4ECDC4), // Sunset teal
    ).animate(CurvedAnimation(
      parent: _backgroundAnimationController,
      curve: Curves.easeInOut,
    ));

    // Start animations
    _logoAnimationController.forward();
    _backgroundAnimationController.repeat(reverse: true);
  }

  Future<void> _startInitialization() async {
    try {
      // Step 1: Initialize weather API connection
      await _updateProgress('Connecting to weather services...', 0.2);
      await Future.delayed(const Duration(milliseconds: 500));

      // Step 2: Check location permissions
      await _updateProgress('Checking location permissions...', 0.4);
      await Future.delayed(const Duration(milliseconds: 500));

      // Step 3: Load user preferences
      await _updateProgress('Loading user preferences...', 0.6);
      await Future.delayed(const Duration(milliseconds: 500));

      // Step 4: Fetch current weather data
      await _updateProgress('Fetching weather data...', 0.8);
      await Future.delayed(const Duration(milliseconds: 500));

      // Step 5: Prepare offline cache
      await _updateProgress('Preparing offline cache...', 1.0);
      await Future.delayed(const Duration(milliseconds: 500));

      // Complete initialization
      setState(() {
        _isInitializing = false;
        _initializationStatus = 'Ready!';
      });

      // Navigate based on user state
      await Future.delayed(const Duration(milliseconds: 500));
      _navigateToNextScreen();
    } catch (e) {
      // Handle initialization errors
      setState(() {
        _isInitializing = false;
        _initializationStatus = 'Connection timeout. Tap to retry.';
      });
    }
  }

  Future<void> _updateProgress(String status, double progress) async {
    if (mounted) {
      setState(() {
        _initializationStatus = status;
        _initializationProgress = progress;
      });
    }
  }

  void _navigateToNextScreen() {
    // Simulate navigation logic based on user state
    // In real implementation, check actual permissions and user state
    final hasLocationPermission = true; // Mock check
    final isFirstTime = false; // Mock check

    if (!hasLocationPermission) {
      Navigator.pushReplacementNamed(context, '/location-permission');
    } else if (isFirstTime) {
      // Navigate to onboarding (not implemented in this scope)
      Navigator.pushReplacementNamed(context, '/weather-dashboard');
    } else {
      Navigator.pushReplacementNamed(context, '/weather-dashboard');
    }
  }

  void _retryInitialization() {
    setState(() {
      _isInitializing = true;
      _initializationProgress = 0.0;
    });
    _startInitialization();
  }

  @override
  void dispose() {
    _logoAnimationController.dispose();
    _backgroundAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _backgroundColorAnimation,
        builder: (context, child) {
          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  _backgroundColorAnimation.value ?? const Color(0xFFFF7B7B),
                  _backgroundColorAnimation.value?.withValues(alpha: 0.7) ??
                      const Color(0xFFFF7B7B).withValues(alpha: 0.7),
                  const Color(0xFF87CEEB), // Sky blue
                  const Color(0xFF4ECDC4), // Teal
                ],
                stops: const [0.0, 0.3, 0.7, 1.0],
              ),
            ),
            child: SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo section
                  Expanded(
                    flex: 3,
                    child: Center(
                      child: AnimatedBuilder(
                        animation: _logoAnimationController,
                        builder: (context, child) {
                          return Transform.scale(
                            scale: _logoScaleAnimation.value,
                            child: Opacity(
                              opacity: _logoFadeAnimation.value,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // Weather logo
                                  Container(
                                    width: 25.w,
                                    height: 25.w,
                                    decoration: BoxDecoration(
                                      color:
                                          Colors.white.withValues(alpha: 0.9),
                                      borderRadius: BorderRadius.circular(4.w),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black
                                              .withValues(alpha: 0.1),
                                          blurRadius: 20,
                                          offset: const Offset(0, 10),
                                        ),
                                      ],
                                    ),
                                    child: Center(
                                      child: CustomIconWidget(
                                        iconName: 'wb_sunny',
                                        color: AppTheme.lightTheme.primaryColor,
                                        size: 12.w,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 3.h),
                                  // App name
                                  Text(
                                    'WeatherWise',
                                    style: AppTheme
                                        .lightTheme.textTheme.headlineLarge
                                        ?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 24.sp,
                                      shadows: [
                                        Shadow(
                                          color: Colors.black
                                              .withValues(alpha: 0.3),
                                          offset: const Offset(0, 2),
                                          blurRadius: 4,
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 1.h),
                                  // Tagline
                                  Text(
                                    'Your Smart Weather Companion',
                                    style: AppTheme
                                        .lightTheme.textTheme.bodyLarge
                                        ?.copyWith(
                                      color:
                                          Colors.white.withValues(alpha: 0.9),
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  // Loading section
                  Expanded(
                    flex: 1,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.w),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Status text
                          Text(
                            _initializationStatus,
                            textAlign: TextAlign.center,
                            style: AppTheme.lightTheme.textTheme.bodyMedium
                                ?.copyWith(
                              color: Colors.white.withValues(alpha: 0.9),
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 3.h),

                          // Progress indicator or retry button
                          _isInitializing
                              ? _buildProgressIndicator()
                              : _buildRetryButton(),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProgressIndicator() {
    return Column(
      children: [
        // Progress bar
        Container(
          width: 60.w,
          height: 0.8.h,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(1.h),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(1.h),
            child: LinearProgressIndicator(
              value: _initializationProgress,
              backgroundColor: Colors.transparent,
              valueColor: AlwaysStoppedAnimation<Color>(
                Colors.white.withValues(alpha: 0.9),
              ),
            ),
          ),
        ),
        SizedBox(height: 2.h),

        // Loading dots animation
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(3, (index) {
            return AnimatedBuilder(
              animation: _backgroundAnimationController,
              builder: (context, child) {
                final delay = index * 0.3;
                final animationValue =
                    (_backgroundAnimationController.value + delay) % 1.0;
                final opacity = (animationValue < 0.5)
                    ? animationValue * 2
                    : (1 - animationValue) * 2;

                return Container(
                  margin: EdgeInsets.symmetric(horizontal: 1.w),
                  width: 2.w,
                  height: 2.w,
                  decoration: BoxDecoration(
                    color:
                        Colors.white.withValues(alpha: 0.3 + (opacity * 0.7)),
                    shape: BoxShape.circle,
                  ),
                );
              },
            );
          }),
        ),
      ],
    );
  }

  Widget _buildRetryButton() {
    return GestureDetector(
      onTap: _retryInitialization,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(2.h),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.5),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomIconWidget(
              iconName: 'refresh',
              color: Colors.white,
              size: 5.w,
            ),
            SizedBox(width: 2.w),
            Text(
              'Retry',
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                color: Colors.white,
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
