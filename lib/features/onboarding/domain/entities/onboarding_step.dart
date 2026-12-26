import 'package:flutter/material.dart';

/// Immutable representation of a single onboarding slide.
class OnboardingStep {
  const OnboardingStep({
    required this.icon,
    required this.badgeIcon,
    required this.badgeLabel,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final IconData badgeIcon;
  final String badgeLabel;
  final String title;
  final String subtitle;
}
