import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../app/app_router.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/service_locator.dart';
import '../widgets/splash_brand_showcase.dart';
import '../widgets/splash_footer.dart';
import '../widgets/splash_top_bar.dart';

/// Animated Splash screen matching Figma node `26:2033`.
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;
  late final Animation<double> _progressAnimation;
  bool _hasNavigated = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppConstants.splashDuration,
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.55, curve: Curves.easeOut),
    );
    _scaleAnimation = Tween<double>(begin: 0.86, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.65, curve: Curves.easeOutBack),
      ),
    );
    _progressAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _continue() {
    if (_hasNavigated || !mounted) return;
    _hasNavigated = true;

    final prefs = sl<SharedPreferences>();
    final onboardingDone =
        prefs.getBool(AppConstants.keyOnboardingDone) ?? false;

    Navigator.of(context).pushReplacementNamed(
      onboardingDone ? AppRouter.dashboard : AppRouter.onboarding,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.pagePadding,
            vertical: AppConstants.space2xl,
          ),
          child: Column(
            children: [
              const SplashTopBar(),
              Expanded(
                child: Center(
                  child: SplashBrandShowcase(
                    scaleAnimation: _scaleAnimation,
                    fadeAnimation: _fadeAnimation,
                  ),
                ),
              ),
              SplashFooter(
                progressAnimation: _progressAnimation,
                onGetStarted: _continue,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
