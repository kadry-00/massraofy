import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/localization/locale_cubit.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../../core/widgets/app_card.dart';

/// Grouped Preferences card (Dark Mode, Language, Currency).
class SettingsPreferencesCard extends StatelessWidget {
  const SettingsPreferencesCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final l10n = context.l10n;
    final isDark = context.isDarkMode;
    final isArabic = context.read<LocaleCubit>().state.isArabic;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.preferences,
          style: textTheme.labelMedium?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: AppConstants.spaceSm),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              _SettingsRow(
                icon: Icons.dark_mode_outlined,
                title: l10n.theme,
                subtitle: l10n.darkModeSubtitle,
                trailing: Switch(
                  value: isDark,
                  activeTrackColor: colorScheme.primary,
                  onChanged: (_) => context
                      .read<ThemeCubit>()
                      .toggleTheme(currentlyDark: isDark),
                ),
              ),
              Divider(color: colorScheme.outline, height: 1),
              _SettingsRow(
                icon: Icons.translate_rounded,
                title: l10n.language,
                subtitle: l10n.languageSubtitle,
                trailing: InkWell(
                  onTap: () => context.read<LocaleCubit>().toggleLocale(),
                  borderRadius: BorderRadius.circular(AppConstants.radiusFull),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.spaceMd,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHighest,
                      borderRadius:
                          BorderRadius.circular(AppConstants.radiusFull),
                    ),
                    child: Text(
                      isArabic ? l10n.languageArabic : l10n.languageEnglish,
                      style: textTheme.labelMedium,
                    ),
                  ),
                ),
              ),
              Divider(color: colorScheme.outline, height: 1),
              _SettingsRow(
                icon: Icons.currency_exchange_rounded,
                title: l10n.currency,
                subtitle: l10n.currencySubtitle,
                trailing: Text(
                  l10n.currencyEgp,
                  style: textTheme.labelMedium?.copyWith(
                    color: colorScheme.primary,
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

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.trailing,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Widget trailing;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.spaceLg,
        vertical: AppConstants.spaceMd,
      ),
      child: Row(
        children: [
          Icon(icon, size: 22, color: colorScheme.primary),
          const SizedBox(width: AppConstants.spaceMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: textTheme.titleMedium),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppConstants.spaceSm),
          trailing,
        ],
      ),
    );
  }
}
