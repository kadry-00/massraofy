import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/widgets/app_button.dart';

/// Bottom loading progress indicator and continue button (Figma `26:2058`).
class SplashFooter extends StatelessWidget {
  const SplashFooter({
    super.key,
    required this.progressAnimation,
    required this.onGetStarted,
  });

  final Animation<double> progressAnimation;
  final VoidCallback onGetStarted;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final l10n = context.l10n;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 192,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppConstants.radiusFull),
            child: AnimatedBuilder(
              animation: progressAnimation,
              builder: (context, _) {
                return LinearProgressIndicator(
                  value: progressAnimation.value,
                  minHeight: 8,
                  backgroundColor: colorScheme.surfaceContainerHighest,
                  valueColor:
                      AlwaysStoppedAnimation<Color>(colorScheme.secondary),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: AppConstants.spaceSm),
        Text(
          l10n.loadingLocalVault,
          style: textTheme.bodySmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: AppConstants.spaceLg),
        AppButton(
          label: l10n.getStarted,
          onPressed: onGetStarted,
        ),
      ],
    );
  }
}
