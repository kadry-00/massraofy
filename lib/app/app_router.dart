import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../features/analytics/presentation/pages/analytics_page.dart';
import '../features/dashboard/presentation/pages/dashboard_page.dart';
import '../features/onboarding/presentation/pages/onboarding_page.dart';
import '../features/settings/presentation/pages/settings_page.dart';
import '../features/splash/presentation/pages/splash_page.dart';
import '../features/suggestions/presentation/pages/smart_suggestions_page.dart';
import '../features/transactions/presentation/pages/add_transaction_page.dart';
import '../features/transactions/presentation/pages/transaction_history_page.dart';
import '../l10n/app_localizations.dart';

/// Centralized route names and transitions for Masroofy.
abstract final class AppRouter {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String dashboard = '/dashboard';
  static const String addTransaction = '/transactions/add';
  static const String transactionHistory = '/transactions';
  static const String analytics = '/analytics';
  static const String suggestions = '/suggestions';
  static const String settings = '/settings';
  static const String reminders = '/reminders';
  static const String backup = '/backup';

  static Route<dynamic> onGenerateRoute(RouteSettings routeSettings) {
    final args = routeSettings.arguments as Map<String, dynamic>?;
    return switch (routeSettings.name) {
      splash => _fadeRoute(const SplashPage(), routeSettings),
      onboarding => _fadeRoute(const OnboardingPage(), routeSettings),
      dashboard => _fadeRoute(const DashboardPage(), routeSettings),
      addTransaction => _fadeRoute(
          AddTransactionPage(
            initialIsExpense: args?['isExpense'] as bool? ?? true,
          ),
          routeSettings,
        ),
      transactionHistory =>
        _fadeRoute(const TransactionHistoryPage(), routeSettings),
      analytics => _fadeRoute(const AnalyticsPage(), routeSettings),
      suggestions => _fadeRoute(const SmartSuggestionsPage(), routeSettings),
      settings => _fadeRoute(const SettingsPage(), routeSettings),
      _ => _fadeRoute(
          const _PhasePlaceholderScreen(title: AppConstants.appName),
          routeSettings,
        ),
    };
  }

  static PageRoute<T> _fadeRoute<T>(Widget page, RouteSettings settings) {
    return PageRouteBuilder<T>(
      settings: settings,
      transitionDuration: AppConstants.animNormal,
      reverseTransitionDuration: AppConstants.animFast,
      pageBuilder: (_, _, _) => page,
      transitionsBuilder: (_, animation, _, child) {
        return FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
          child: child,
        );
      },
    );
  }
}

class _PhasePlaceholderScreen extends StatelessWidget {
  const _PhasePlaceholderScreen({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(AppConstants.radiusXl),
                ),
                child: Icon(
                  Icons.account_balance_wallet_rounded,
                  size: 36,
                  color: colorScheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(height: AppConstants.spaceLg),
              Text(title, style: textTheme.headlineMedium),
              const SizedBox(height: AppConstants.spaceSm),
              Text(
                AppLocalizations.of(context).phaseFoundationReady,
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
