import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/dashboard_summary.dart';
import 'dashboard_state.dart';

/// Holds Dashboard UI state and bottom-nav tab selection.
///
/// Ready to be connected to the Drift-backed repository in the database phase.
class DashboardCubit extends Cubit<DashboardState> {
  DashboardCubit() : super(const DashboardState());

  Future<void> loadDashboard() async {
    emit(state.copyWith(status: DashboardStatus.loading));
    emit(
      state.copyWith(
        status: DashboardStatus.loaded,
        summary: const DashboardSummary(
          topCategories: [
            CategorySpending(nameKey: 'groceries', amount: 0),
            CategorySpending(nameKey: 'food', amount: 0),
            CategorySpending(nameKey: 'transport', amount: 0),
          ],
        ),
      ),
    );
  }

  void selectTab(int index) {
    if (index == state.selectedTabIndex) return;
    emit(state.copyWith(selectedTabIndex: index));
  }
}
