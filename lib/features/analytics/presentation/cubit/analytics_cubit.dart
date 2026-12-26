import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/analytics_summary.dart';
import 'analytics_state.dart';

/// Holds Analytics UI state and Weekly/Monthly trend toggle.
///
/// Ready to be wired to Drift + SQLite aggregations in the database phase.
class AnalyticsCubit extends Cubit<AnalyticsState> {
  AnalyticsCubit() : super(const AnalyticsState());

  void loadAnalytics() {
    emit(
      const AnalyticsState(
        summary: AnalyticsSummary(
          weeklyTrend: [
            TrendBarItem(periodIndex: 6, value: 0),
            TrendBarItem(periodIndex: 7, value: 0),
            TrendBarItem(periodIndex: 1, value: 0),
            TrendBarItem(periodIndex: 2, value: 0),
            TrendBarItem(periodIndex: 3, value: 0),
            TrendBarItem(periodIndex: 4, value: 0),
            TrendBarItem(periodIndex: 5, value: 0, isHighlighted: true),
          ],
          monthlyTrend: [
            TrendBarItem(periodIndex: 1, value: 0),
            TrendBarItem(periodIndex: 2, value: 0),
            TrendBarItem(periodIndex: 3, value: 0),
            TrendBarItem(periodIndex: 4, value: 0, isHighlighted: true),
          ],
        ),
      ),
    );
  }

  void selectPeriod(TrendPeriod period) {
    if (period == state.selectedPeriod) return;
    emit(state.copyWith(selectedPeriod: period));
  }
}
