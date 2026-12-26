import 'package:flutter/material.dart';

import '../../../../app/app_router.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../dashboard/presentation/widgets/dashboard_bottom_nav.dart';
import '../widgets/settings_backup_card.dart';
import '../widgets/settings_notifications_card.dart';
import '../widgets/settings_preferences_card.dart';
import '../widgets/settings_privacy_banner.dart';
import '../widgets/settings_top_bar.dart';

/// Settings screen matching Figma `22:986` (Light) & `22:1800` (Dark).
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  void _onSelectTab(BuildContext context, int index) {
    switch (index) {
      case 0:
        Navigator.of(context).pushReplacementNamed(AppRouter.dashboard);
      case 1:
        Navigator.of(context).pushReplacementNamed(AppRouter.transactionHistory);
      case 2:
        Navigator.of(context).pushReplacementNamed(AppRouter.analytics);
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppConstants.pagePadding,
            AppConstants.spaceMd,
            AppConstants.pagePadding,
            AppConstants.space3xl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SettingsTopBar(),
              const SizedBox(height: AppConstants.spaceLg),
              const SettingsPrivacyBanner(),
              const SizedBox(height: AppConstants.space2xl),
              const SettingsPreferencesCard(),
              const SizedBox(height: AppConstants.space2xl),
              SettingsNotificationsCard(
                onTap: () =>
                    Navigator.of(context).pushNamed(AppRouter.reminders),
              ),
              const SizedBox(height: AppConstants.space2xl),
              SettingsBackupCard(
                onBackup: () => context.showSnack(l10n.backupComingSoon),
                onRestore: () => context.showSnack(l10n.backupComingSoon),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: DashboardBottomNav(
        selectedIndex: 3,
        onSelectTab: (index) => _onSelectTab(context, index),
        onAddPressed: () => Navigator.of(context).pushNamed(
          AppRouter.addTransaction,
          arguments: {'isExpense': true},
        ),
      ),
    );
  }
}
