import 'package:flutter/material.dart';

import '../constants/app_constants.dart';

/// Reusable centered loading indicator with an optional message.
class AppLoading extends StatelessWidget {
  const AppLoading({super.key, this.message, this.size = 32});

  final String? message;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              color: colorScheme.primary,
            ),
          ),
          if (message != null) ...[
            const SizedBox(height: AppConstants.spaceMd),
            Text(
              message!,
              style: textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}
