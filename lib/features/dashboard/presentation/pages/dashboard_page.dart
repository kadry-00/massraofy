import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/app_router.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/service_locator.dart';
import '../cubit/dashboard_cubit.dart';
import '../cubit/dashboard_state.dart';
import '../widgets/dashboard_balance_card.dart';
import '../widgets/dashboard_bottom_nav.dart';
import '../widgets/dashboard_greeting_section.dart';
import '../widgets/dashboard_quick_actions.dart';
import '../widgets/dashboard_recent_transactions.dart';
import '../widgets/dashboard_spending_progress_card.dart';
import '../widgets/dashboard_top_bar.dart';

/// Main Dashboard screen matching Figma node `22:8` (Light) and `22:188` (Dark).
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<DashboardCubit>(
      create: (_) => sl<DashboardCubit>()..loadDashboard(),
      child: const _DashboardView(),
    );
  }
}

class _DashboardView extends StatelessWidget {
  const _DashboardView();

  void _openAddTransaction(BuildContext context, {required bool isExpense}) {
    Navigator.of(context).pushNamed(
      AppRouter.addTransaction,
      arguments: {'isExpense': isExpense},
    );
  }

  void _onSelectTab(BuildContext context, int index) {
    context.read<DashboardCubit>().selectTab(index);
    switch (index) {
      case 1:
        Navigator.of(context).pushNamed(AppRouter.transactionHistory);
      case 2:
        Navigator.of(context).pushNamed(AppRouter.analytics);
      case 3:
        Navigator.of(context).pushNamed(AppRouter.settings);
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardCubit, DashboardState>(
      builder: (context, state) {
        final summary = state.summary;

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
                  const DashboardTopBar(),
                  const SizedBox(height: AppConstants.spaceLg),
                  DashboardGreetingSection(
                    onQuickAdd: () =>
                        Navigator.of(context).pushNamed(AppRouter.suggestions),
                  ),
                  const SizedBox(height: AppConstants.spaceLg),
                  DashboardBalanceCard(
                    availableBalance: summary.availableBalance,
                    totalIncome: summary.totalIncome,
                    totalExpenses: summary.totalExpenses,
                  ),
                  const SizedBox(height: AppConstants.spaceLg),
                  DashboardQuickActions(
                    onAddExpense: () =>
                        _openAddTransaction(context, isExpense: true),
                    onAddIncome: () =>
                        _openAddTransaction(context, isExpense: false),
                  ),
                  const SizedBox(height: AppConstants.spaceLg),
                  DashboardSpendingProgressCard(summary: summary),
                  const SizedBox(height: AppConstants.space2xl),
                  DashboardRecentTransactions(
                    transactions: summary.recentTransactions,
                    onSeeAll: () => Navigator.of(context)
                        .pushNamed(AppRouter.transactionHistory),
                    onAddExpense: () =>
                        _openAddTransaction(context, isExpense: true),
                  ),
                ],
              ),
            ),
          ),
          bottomNavigationBar: DashboardBottomNav(
            selectedIndex: state.selectedTabIndex,
            onSelectTab: (index) => _onSelectTab(context, index),
            onAddPressed: () => _openAddTransaction(context, isExpense: true),
          ),
        );
      },
    );
  }
}
