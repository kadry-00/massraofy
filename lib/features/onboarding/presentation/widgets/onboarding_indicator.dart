import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';

/// Animated dot/pill indicator for onboarding steps (Figma `26:2025`).
class OnboardingIndicator extends StatelessWidget {
  const OnboardingIndicator({
    super.key,
    required this.count,
    required this.currentIndex,
    this.onDotTap,
  });

  final int count;
  final int currentIndex;
  final ValueChanged<int>? onDotTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (index) {
        final isActive = index == currentIndex;
        return GestureDetector(
          onTap: onDotTap != null ? () => onDotTap!(index) : null,
          child: AnimatedContainer(
            duration: AppConstants.animNormal,
            curve: Curves.easeOutCubic,
            margin: const EdgeInsets.symmetric(
              horizontal: AppConstants.spaceXs,
            ),
            width: isActive ? 32 : 8,
            height: 8,
            decoration: BoxDecoration(
              color: isActive ? colorScheme.secondary : colorScheme.outline,
              borderRadius: BorderRadius.circular(AppConstants.radiusFull),
            ),
          ),
        );
      }),
    );
  }
}
