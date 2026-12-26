import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../app/app_router.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../dashboard/presentation/widgets/dashboard_bottom_nav.dart';
import '../cubit/analytics_cubit.dart';
import '../cubit/analytics_state.dart';
import '../widgets/analytics_expense_breakdown_card.dart';
import '../widgets/analytics_saving_tip_card.dart';
import '../widgets/analytics_spending_trend_card.dart';
import '../widgets/analytics_summary_card.dart';
import '../widgets/analytics_top_bar.dart';
import '../widgets/analytics_top_categories_card.dart';

/// Analytics screen matching Figma `22:721` (Light) & `22:1535` (Dark).
class AnalyticsPage extends StatelessWidget {
  const AnalyticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AnalyticsCubit>(
      create: (_) => AnalyticsCubit()..loadAnalytics(),
      child: const _AnalyticsView(),
    );
  }
}

class _AnalyticsView extends StatelessWidget {
  const _AnalyticsView();

  void _onSelectTab(BuildContext context, int index) {
    switch (index) {
      case 0:
        Navigator.of(context).pushReplacementNamed(AppRouter.dashboard);
      case 1:
        Navigator.of(context).pushReplacementNamed(AppRouter.transactionHistory);
      case 3:
        Navigator.of(context).pushReplacementNamed(AppRouter.settings);
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).languageCode;
    final monthLabel = DateFormat('MMM yyyy', locale).format(DateTime.now());

    return BlocBuilder<AnalyticsCubit, AnalyticsState>(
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
                  const AnalyticsTopBar(),
                  const SizedBox(height: AppConstants.spaceLg),
                  AnalyticsSummaryCard(
                    totalSpending: summary.totalSpending,
                    comparisonLabel: summary.comparisonLabel,
                  ),
                  const SizedBox(height: AppConstants.spaceLg),
                  AnalyticsExpenseBreakdownCard(
                    totalSpending: summary.totalSpending,
                    breakdown: summary.breakdown,
                    monthLabel: monthLabel,
                  ),
                  const SizedBox(height: AppConstants.spaceLg),
                  AnalyticsSpendingTrendCard(
                    selectedPeriod: state.selectedPeriod,
                    bars: state.activeTrend,
                    onPeriodChanged:
                        context.read<AnalyticsCubit>().selectPeriod,
                  ),
                  const SizedBox(height: AppConstants.space2xl),
                  AnalyticsTopCategoriesCard(
                    categories: summary.breakdown,
                    totalSpending: summary.totalSpending,
                  ),
                  if (summary.savingTip != null) ...[
                    const SizedBox(height: AppConstants.spaceLg),
                    AnalyticsSavingTipCard(tip: summary.savingTip!),
                  ],
                ],
              ),
            ),
          ),
          bottomNavigationBar: DashboardBottomNav(
            selectedIndex: 2,
            onSelectTab: (index) => _onSelectTab(context, index),
            onAddPressed: () => Navigator.of(context).pushNamed(
              AppRouter.addTransaction,
              arguments: {'isExpense': true},
            ),
          ),
        );
      },
    );
  }
}
