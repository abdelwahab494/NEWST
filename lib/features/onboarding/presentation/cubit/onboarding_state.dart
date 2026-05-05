// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'onboarding_cubit.dart';

abstract class OnboardingState extends Equatable {
  @override
  List<Object?> get props => [];
}

class OnboardingInitial extends OnboardingState {
  final int currentIndex;
  final List<OnboardingModel> screens = [
    OnboardingModel(
      image: AppAssets.onboardingOnboarding1,
      title: "Trending News",
      description:
          "Stay in the loop with the biggest breaking stories in a stunning visual slider. Just swipe to explore what's trending right now!",
    ),
    OnboardingModel(
      image: AppAssets.onboardingOnboarding2,
      title: "Pick What You Love",
      description:
          "No more endless scrolling! Tap into your favorite topics like Tech, Politics, or Sports and get personalized news in seconds",
    ),
    OnboardingModel(
      image: AppAssets.onboardingOnboarding3,
      title: "Save It. Read It Later. Stay Smart.",
      description:
          "Found something interesting? Tap the bookmark and come back to it anytime. Never lose a great read again!",
    ),
  ];

  OnboardingInitial({required this.currentIndex});

  bool get isLastPage => currentIndex == screens.length - 1;

  @override
  List<Object?> get props => [currentIndex];

  OnboardingInitial copyWith({int? currentIndex}) {
    return OnboardingInitial(currentIndex: currentIndex ?? this.currentIndex);
  }
}

class OnboardingError extends OnboardingState {
  final String? message;

  OnboardingError(this.message);

  @override
  List<Object?> get props => [message];
}

class OnboardingNavigate extends OnboardingState {
  final StartingEnum status;

  OnboardingNavigate(this.status);

  @override
  List<Object?> get props => [status];
}
