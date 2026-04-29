import 'package:newst/imports.dart';

part 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  final SaveOnboardingUsecase saveOnboardingUsecase;
  final StartingAppUsecase startingAppUsecase;

  OnboardingCubit({
    required this.saveOnboardingUsecase,
    required this.startingAppUsecase,
  }) : super(OnboardingInitial(currentIndex: 0));

  void changeIndex(int index) {
    if (state is OnboardingInitial) {
      final curr = state as OnboardingInitial;
      emit(curr.copyWith(currentIndex: index));
    }
  }

  Future<void> navigation() async {
    final result = await saveOnboardingUsecase(NoParams());

    result.fold(
      (failure) => emit(OnboardingError(failure.message)),
      (status) => emit(OnboardingNavigate(status)),
    );
  }

  Future<void> starting() async {
    debugPrint("7- Cubit starting()");
    final result = await startingAppUsecase(NoParams());

    result.fold(
      (failure) {
        debugPrint("8- Cubit Failure: ${failure.message}");
        emit(OnboardingError(failure.message));
      },
      (status) {
        debugPrint("8- Cubit Success: $status");
        emit(OnboardingNavigate(status));
      },
    );
  }
}
