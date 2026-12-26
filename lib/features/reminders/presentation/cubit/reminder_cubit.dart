import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/app_constants.dart';
import 'reminder_state.dart';

/// Persists daily reminder toggle and time (default 10:00 PM) locally.
class ReminderCubit extends Cubit<ReminderState> {
  ReminderCubit(this._prefs)
    : super(
        ReminderState(
          isEnabled: _prefs.getBool(AppConstants.keyReminderEnabled) ?? true,
          time: TimeOfDay(
            hour: _prefs.getInt(AppConstants.keyReminderHour) ?? 22,
            minute: _prefs.getInt(AppConstants.keyReminderMinute) ?? 0,
          ),
        ),
      );

  final SharedPreferences _prefs;

  Future<void> setEnabled({required bool enabled}) async {
    emit(state.copyWith(isEnabled: enabled));
    await _prefs.setBool(AppConstants.keyReminderEnabled, enabled);
  }

  Future<void> setTime(TimeOfDay time) async {
    emit(state.copyWith(time: time));
    await _prefs.setInt(AppConstants.keyReminderHour, time.hour);
    await _prefs.setInt(AppConstants.keyReminderMinute, time.minute);
  }
}
