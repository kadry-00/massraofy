import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/widgets/app_card.dart';

/// Reminder time selector card with quick preset chips (`22:1107` & `22:1921`).
class ReminderTimeCard extends StatelessWidget {
  const ReminderTimeCard({
    super.key,
    required this.selectedTime,
    required this.onPickTime,
    required this.onSelectPreset,
  });

  final TimeOfDay selectedTime;
  final VoidCallback onPickTime;
  final ValueChanged<TimeOfDay> onSelectPreset;

  static const List<TimeOfDay> _presets = [
    TimeOfDay(hour: 20, minute: 0),
    TimeOfDay(hour: 21, minute: 0),
    TimeOfDay(hour: 22, minute: 0),
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final l10n = context.l10n;
    final formattedTime = selectedTime.format(context);

    return AppCard(
      padding: const EdgeInsets.all(AppConstants.spaceLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(l10n.reminderTime, style: textTheme.titleMedium),
              Text(
                formattedTime,
                style: textTheme.headlineMedium?.copyWith(
                  color: colorScheme.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppConstants.spaceMd),
          InkWell(
            onTap: onPickTime,
            borderRadius: BorderRadius.circular(AppConstants.radiusMd),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.spaceLg,
                vertical: AppConstants.spaceMd,
              ),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(AppConstants.radiusMd),
                border: Border.all(color: colorScheme.outline),
              ),
              child: Text(formattedTime, style: textTheme.bodyLarge),
            ),
          ),
          const SizedBox(height: AppConstants.spaceMd),
          Wrap(
            spacing: AppConstants.spaceSm,
            runSpacing: AppConstants.spaceSm,
            children: [
              for (final preset in _presets)
                Builder(
                  builder: (_) {
                    final isSelected =
                        preset.hour == selectedTime.hour &&
                        preset.minute == selectedTime.minute;
                    return InkWell(
                      onTap: () => onSelectPreset(preset),
                      borderRadius: BorderRadius.circular(
                        AppConstants.radiusFull,
                      ),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppConstants.spaceMd,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? colorScheme.primaryContainer
                              : colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(
                            AppConstants.radiusFull,
                          ),
                        ),
                        child: Text(
                          preset.format(context),
                          style: textTheme.labelMedium?.copyWith(
                            color: isSelected
                                ? colorScheme.onPrimaryContainer
                                : colorScheme.onSurface,
                          ),
                        ),
                      ),
                    );
                  },
                ),
            ],
          ),
        ],
      ),
    );
  }
}
