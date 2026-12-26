import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/transactions/presentation/cubit/expense_category_cubit.dart';
import '../../features/dashboard/presentation/cubit/dashboard_cubit.dart';
import '../../features/onboarding/presentation/cubit/onboarding_cubit.dart';
import '../localization/locale_cubit.dart';
import '../theme/theme_cubit.dart';

final GetIt sl = GetIt.instance;

/// Initializes core singletons and Cubit factories for dependency injection.
///
/// Feature datasources, repositories, use cases, and Cubits will be registered
/// here as each phase is implemented.
Future<void> initServiceLocator() async {
  final prefs = await SharedPreferences.getInstance();

  if (!sl.isRegistered<SharedPreferences>()) {
    sl.registerSingleton<SharedPreferences>(prefs);
  }

  if (!sl.isRegistered<ThemeCubit>()) {
    sl.registerLazySingleton<ThemeCubit>(() => ThemeCubit(sl()));
  }

  if (!sl.isRegistered<LocaleCubit>()) {
    sl.registerLazySingleton<LocaleCubit>(() => LocaleCubit(sl()));
  }

  if (!sl.isRegistered<OnboardingCubit>()) {
    sl.registerFactory<OnboardingCubit>(() => OnboardingCubit(sl()));
  }

  if (!sl.isRegistered<DashboardCubit>()) {
    sl.registerFactory<DashboardCubit>(DashboardCubit.new);
  }

  if (!sl.isRegistered<ExpenseCategoryCubit>()) {
    sl.registerLazySingleton<ExpenseCategoryCubit>(
      ExpenseCategoryCubit.new,
      dispose: (cubit) => cubit.close(),
    );
  }
}
