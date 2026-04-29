// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'onboarding_cubit.dart';

abstract class OnboardingState extends Equatable {
  @override
  List<Object?> get props => [];
}

class OnboardingInitial extends OnboardingState {
  final int currentIndex;

  OnboardingInitial({required this.currentIndex});

  bool get isLastPage => currentIndex == 2;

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

