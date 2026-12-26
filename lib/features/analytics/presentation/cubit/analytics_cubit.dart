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
            TrendBarItem(label: 'Sat', value: 0),
            TrendBarItem(label: 'Sun', value: 0),
            TrendBarItem(label: 'Mon', value: 0),
            TrendBarItem(label: 'Tue', value: 0),
            TrendBarItem(label: 'Wed', value: 0),
            TrendBarItem(label: 'Thu', value: 0),
            TrendBarItem(label: 'Fri', value: 0, isHighlighted: true),
          ],
          monthlyTrend: [
            TrendBarItem(label: 'W1', value: 0),
            TrendBarItem(label: 'W2', value: 0),
            TrendBarItem(label: 'W3', value: 0),
            TrendBarItem(label: 'W4', value: 0, isHighlighted: true),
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
