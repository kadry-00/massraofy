import 'package:equatable/equatable.dart';

class OnboardingState extends Equatable {
  const OnboardingState({
    this.currentIndex = 0,
    this.totalSteps = 3,
    this.isCompleted = false,
  });

  final int currentIndex;
  final int totalSteps;
  final bool isCompleted;

  bool get isLastStep => currentIndex >= totalSteps - 1;

  OnboardingState copyWith({
    int? currentIndex,
    int? totalSteps,
    bool? isCompleted,
  }) {
    return OnboardingState(
      currentIndex: currentIndex ?? this.currentIndex,
      totalSteps: totalSteps ?? this.totalSteps,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  @override
  List<Object?> get props => [currentIndex, totalSteps, isCompleted];
}
