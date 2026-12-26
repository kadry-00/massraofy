import 'package:equatable/equatable.dart';

import '../../domain/entities/dashboard_summary.dart';

enum DashboardStatus { initial, loading, loaded, failure }

class DashboardState extends Equatable {
  const DashboardState({
    this.status = DashboardStatus.initial,
    this.summary = const DashboardSummary(),
    this.selectedTabIndex = 0,
    this.errorMessage,
  });

  final DashboardStatus status;
  final DashboardSummary summary;
  final int selectedTabIndex;
  final String? errorMessage;

  DashboardState copyWith({
    DashboardStatus? status,
    DashboardSummary? summary,
    int? selectedTabIndex,
    String? errorMessage,
  }) {
    return DashboardState(
      status: status ?? this.status,
      summary: summary ?? this.summary,
      selectedTabIndex: selectedTabIndex ?? this.selectedTabIndex,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, summary, selectedTabIndex, errorMessage];
}
