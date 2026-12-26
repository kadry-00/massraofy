import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/entities/suggestion_item.dart';

/// Highlighted "Suggested for Right Now" card matching Figma `22:892`.
class SuggestionsRightNowCard extends StatelessWidget {
  const SuggestionsRightNowCard({
    super.key,
    required this.item,
    required this.onQuickAdd,
  });

  final SuggestionItem item;
  final VoidCallback onQuickAdd;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final l10n = context.l10n;
    final isDark = context.isDarkMode;

    final iconBg = isDark
        ? AppColors.warningContainerDark
        : AppColors.warningContainerLight;
    final iconFg = isDark
        ? AppColors.onWarningContainerDark
        : AppColors.onWarningContainerLight;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.suggestedForRightNow, style: textTheme.titleLarge),
        const SizedBox(height: AppConstants.spaceMd),
        AppCard(
          padding: const EdgeInsets.all(AppConstants.spaceLg),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(AppConstants.radiusMd),
                ),
                child: Icon(item.icon, size: 22, color: iconFg),
              ),
              const SizedBox(width: AppConstants.spaceMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.title, style: textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(
                      l10n.usuallyLoggedAroundNow,
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppConstants.spaceSm),
              ElevatedButton(
                onPressed: onQuickAdd,
                style: ElevatedButton.styleFrom(
                  backgroundColor: colorScheme.primary,
                  foregroundColor: colorScheme.onPrimary,
                  minimumSize: const Size(0, 36),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.spaceMd,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(AppConstants.radiusFull),
                  ),
                ),
                child: Text(
                  CurrencyFormatter.formatSigned(
                    item.amount,
                    isIncome: true,
                    currencySymbol: l10n.currencyEgp,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
