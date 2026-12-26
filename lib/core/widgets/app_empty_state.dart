import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import 'app_button.dart';

/// Reusable empty state placeholder with icon, title, subtitle, and optional CTA.
class AppEmptyState extends StatelessWidget {
  const AppEmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final compact =
            constraints.maxHeight.isFinite && constraints.maxHeight < 280;
        final content = Padding(
          padding: EdgeInsets.all(
            compact ? AppConstants.spaceMd : AppConstants.space2xl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: compact ? 56 : 72,
                height: compact ? 56 : 72,
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(AppConstants.radiusXl),
                ),
                child: Icon(
                  icon,
                  size: compact ? 24 : 32,
                  color: colorScheme.primary,
                ),
              ),
              SizedBox(
                height: compact ? AppConstants.spaceMd : AppConstants.spaceLg,
              ),
              Text(
                title,
                style: textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              if (subtitle != null) ...[
                SizedBox(
                  height: compact ? AppConstants.spaceXs : AppConstants.spaceSm,
                ),
                Text(
                  subtitle!,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
              if (actionLabel != null && onAction != null) ...[
                SizedBox(
                  height: compact ? AppConstants.spaceMd : AppConstants.spaceXl,
                ),
                AppButton(
                  label: actionLabel!,
                  onPressed: onAction,
                  isFullWidth: false,
                ),
              ],
            ],
          ),
        );

        if (!compact) return Center(child: content);
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(child: content),
          ),
        );
      },
    );
  }
}
