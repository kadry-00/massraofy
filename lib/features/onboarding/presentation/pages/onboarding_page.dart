import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/app_router.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/widgets/app_button.dart';
import '../../domain/entities/onboarding_step.dart';
import '../cubit/onboarding_cubit.dart';
import '../cubit/onboarding_state.dart';
import '../widgets/onboarding_indicator.dart';
import '../widgets/onboarding_step_content.dart';
import '../widgets/onboarding_top_bar.dart';

/// Onboarding screen matching Figma node `26:1997` with Light/Dark & EN/AR RTL.
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<OnboardingCubit>(
      create: (_) => sl<OnboardingCubit>(),
      child: const _OnboardingView(),
    );
  }
}

class _OnboardingView extends StatefulWidget {
  const _OnboardingView();

  @override
  State<_OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<_OnboardingView> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  List<OnboardingStep> _buildSteps(BuildContext context) {
    final l10n = context.l10n;
    return [
      OnboardingStep(
        icon: Icons.bolt_rounded,
        badgeIcon: Icons.local_cafe_outlined,
        badgeLabel: l10n.onboardingStep1Badge,
        title: l10n.onboardingStep1Title,
        subtitle: l10n.onboardingStep1Subtitle,
      ),
      OnboardingStep(
        icon: Icons.pie_chart_rounded,
        badgeIcon: Icons.trending_up_rounded,
        badgeLabel: l10n.onboardingStep2Badge,
        title: l10n.onboardingStep2Title,
        subtitle: l10n.onboardingStep2Subtitle,
      ),
      OnboardingStep(
        icon: Icons.notifications_active_rounded,
        badgeIcon: Icons.lock_outline_rounded,
        badgeLabel: l10n.onboardingStep3Badge,
        title: l10n.onboardingStep3Title,
        subtitle: l10n.onboardingStep3Subtitle,
      ),
    ];
  }

  void _animateToPage(int index) {
    _pageController.animateToPage(
      index,
      duration: AppConstants.animNormal,
      curve: Curves.easeOutCubic,
    );
  }

  void _onNextPressed(OnboardingState state) {
    if (state.isLastStep) {
      context.read<OnboardingCubit>().completeOnboarding();
    } else {
      _animateToPage(state.currentIndex + 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final steps = _buildSteps(context);

    return BlocListener<OnboardingCubit, OnboardingState>(
      listenWhen: (previous, current) =>
          !previous.isCompleted && current.isCompleted,
      listener: (context, _) {
        Navigator.of(context).pushReplacementNamed(AppRouter.dashboard);
      },
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.pagePadding,
              vertical: AppConstants.space2xl,
            ),
            child: Column(
              children: [
                OnboardingTopBar(
                  onSkip: () =>
                      context.read<OnboardingCubit>().completeOnboarding(),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: steps.length,
                    onPageChanged: context.read<OnboardingCubit>().onPageChanged,
                    itemBuilder: (_, index) =>
                        OnboardingStepContent(step: steps[index]),
                  ),
                ),
                BlocBuilder<OnboardingCubit, OnboardingState>(
                  builder: (context, state) {
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        OnboardingIndicator(
                          count: steps.length,
                          currentIndex: state.currentIndex,
                          onDotTap: _animateToPage,
                        ),
                        const SizedBox(height: AppConstants.spaceLg),
                        AppButton(
                          label: state.isLastStep ? l10n.getStarted : l10n.next,
                          onPressed: () => _onNextPressed(state),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
