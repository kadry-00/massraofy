import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/app_constants.dart';
import 'locale_state.dart';

/// Manages Arabic (RTL) / English (LTR) locale with SharedPreferences persistence.
class LocaleCubit extends Cubit<LocaleState> {
  LocaleCubit(this._prefs) : super(LocaleState(locale: _loadLocale(_prefs)));

  final SharedPreferences _prefs;

  static Locale _loadLocale(SharedPreferences prefs) {
    final code = prefs.getString(AppConstants.keyLocale);
    return Locale(code == 'ar' ? 'ar' : 'en');
  }

  Future<void> setLocale(Locale locale) async {
    if (locale.languageCode != 'en' && locale.languageCode != 'ar') return;
    emit(state.copyWith(locale: locale));
    await _prefs.setString(AppConstants.keyLocale, locale.languageCode);
  }

  Future<void> toggleLocale() async {
    await setLocale(Locale(state.isArabic ? 'en' : 'ar'));
  }
}
