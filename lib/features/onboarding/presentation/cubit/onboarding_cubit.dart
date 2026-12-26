import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/app_constants.dart';
import 'onboarding_state.dart';

/// Manages onboarding step progression and persists completion locally.
class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit(this._prefs, {int totalSteps = 3})
    : super(OnboardingState(totalSteps: totalSteps));

  final SharedPreferences _prefs;

  void onPageChanged(int index) {
    if (index < 0 || index >= state.totalSteps) return;
    emit(state.copyWith(currentIndex: index));
  }

  Future<void> completeOnboarding() async {
    await _prefs.setBool(AppConstants.keyOnboardingDone, true);
    emit(state.copyWith(isCompleted: true));
  }
}
