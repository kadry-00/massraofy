import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/localization/locale_cubit.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/theme_cubit.dart';

/// Top bar for Analytics matching Figma `22:721` (Light) & `22:1535` (Dark).
class AnalyticsTopBar extends StatelessWidget {
  const AnalyticsTopBar({super.key});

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
            Container(
              width: 36,
              height: 36,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: colorScheme.secondary,
                borderRadius: BorderRadius.circular(AppConstants.radiusMd),
              ),
              child: const Icon(
                Icons.account_balance_wallet_rounded,
                size: 20,
                color: AppColors.white,
              ),
            ),
            const SizedBox(width: AppConstants.spaceSm),
            Text(l10n.analyticsTitle, style: textTheme.titleLarge),
          ],
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            InkWell(
              onTap: () => context.read<LocaleCubit>().toggleLocale(),
              borderRadius: BorderRadius.circular(AppConstants.radiusFull),
              child: Container(
                height: 28,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.spaceMd,
                ),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: BorderRadius.circular(AppConstants.radiusFull),
                  border: Border.all(color: colorScheme.outline),
                ),
                child: Text(
                  l10n.languageToggle,
                  style: textTheme.labelMedium?.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppConstants.spaceSm),
            Tooltip(
              message: l10n.toggleThemeTooltip,
              child: InkWell(
                onTap: () => context
                    .read<ThemeCubit>()
                    .toggleTheme(currentlyDark: isDark),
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
      ],
    );
  }
}
