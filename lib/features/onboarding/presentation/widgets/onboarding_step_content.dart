import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../domain/entities/onboarding_step.dart';
import 'onboarding_illustration_card.dart';

/// Displays one complete onboarding step: illustration card, title, and subtitle.
class OnboardingStepContent extends StatelessWidget {
  const OnboardingStepContent({
    super.key,
    required this.step,
  });

  final OnboardingStep step;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    final colorScheme = context.colorScheme;

    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            OnboardingIllustrationCard(
              icon: step.icon,
              badgeIcon: step.badgeIcon,
              badgeLabel: step.badgeLabel,
            ),
            const SizedBox(height: AppConstants.space2xl),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.spaceLg,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    step.title,
                    style: textTheme.headlineMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppConstants.spaceSm),
                  Text(
                    step.subtitle,
                    style: textTheme.bodyLarge?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
