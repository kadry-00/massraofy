import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/localization/locale_cubit.dart';
import '../../../../core/theme/theme_cubit.dart';

/// Top bar for the Onboarding screen matching Figma node `26:1998`.
///
/// Displays the language toggle pill, theme toggle button, and Skip action.
class OnboardingTopBar extends StatelessWidget {
  const OnboardingTopBar({
    super.key,
    required this.onSkip,
  });

  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final l10n = context.l10n;
    final isDark = context.isDarkMode;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _PillActionButton(
              onTap: () => context.read<LocaleCubit>().toggleLocale(),
              child: Text(
                l10n.languageToggle,
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
            ),
            const SizedBox(width: AppConstants.spaceSm),
            Tooltip(
              message: l10n.toggleThemeTooltip,
              child: InkWell(
                onTap: () =>
                    context.read<ThemeCubit>().toggleTheme(currentlyDark: isDark),
                borderRadius: BorderRadius.circular(AppConstants.radiusFull),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: colorScheme.surface,
                    shape: BoxShape.circle,
                    border: Border.all(color: colorScheme.outline),
                  ),
                  child: Icon(
                    isDark
                        ? Icons.light_mode_outlined
                        : Icons.dark_mode_outlined,
                    size: 16,
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
            ),
          ],
        ),
        TextButton(
          onPressed: onSkip,
          style: TextButton.styleFrom(
            foregroundColor: colorScheme.primary,
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.spaceMd,
              vertical: AppConstants.spaceXs,
            ),
          ),
          child: Text(
            l10n.skip,
            style: textTheme.labelLarge?.copyWith(color: colorScheme.primary),
          ),
        ),
      ],
    );
  }
}

class _PillActionButton extends StatelessWidget {
  const _PillActionButton({
    required this.onTap,
    required this.child,
  });

  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppConstants.radiusFull),
      child: Container(
        height: 28,
        padding: const EdgeInsets.symmetric(horizontal: AppConstants.spaceMd),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(AppConstants.radiusFull),
          border: Border.all(color: colorScheme.outline),
        ),
        child: child,
      ),
    );
  }
}
