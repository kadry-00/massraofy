import 'package:equatable/equatable.dart';

import '../../domain/entities/analytics_summary.dart';

enum TrendPeriod { weekly, monthly }

class AnalyticsState extends Equatable {
  const AnalyticsState({
    this.summary = const AnalyticsSummary(),
    this.selectedPeriod = TrendPeriod.weekly,
  });

  final AnalyticsSummary summary;
  final TrendPeriod selectedPeriod;

  List<TrendBarItem> get activeTrend =>
      selectedPeriod == TrendPeriod.weekly
          ? summary.weeklyTrend
          : summary.monthlyTrend;

  AnalyticsState copyWith({
    AnalyticsSummary? summary,
    TrendPeriod? selectedPeriod,
  }) {
    return AnalyticsState(
      summary: summary ?? this.summary,
      selectedPeriod: selectedPeriod ?? this.selectedPeriod,
    );
  }

  @override
  List<Object?> get props => [summary, selectedPeriod];
}
