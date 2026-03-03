import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:newst/imports.dart';

class OnboardingController extends ChangeNotifier with NotifyListnersMixin{
  int _currentIndex = 0;

  int get currentIndex => _currentIndex;
  bool get isLastPage => _currentIndex == 2;

  set currentIndex(int value) {
    _currentIndex = value;
    notifyListeners();
  }

  Future<void> navigation({
    required PageController pageController,
    required BuildContext context,
    bool isSkip = false,
  }) async {
    final bool isLoginBool = AuthHelper.getLoginBool();
    if (isLastPage || isSkip) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (c) => !isLoginBool ? LoginScreen() : RootScreen(),
        ),
      );
      await OnboardingHelper.setOnboardingBool(true);
    } else {
      pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }
}

class OnboardingState extends Equatable {
  final int currentIndex;

  const OnboardingState({required this.currentIndex});

  bool get isLastPage => currentIndex == 2;

  OnboardingState copyWith({int? currentIndex}) {
    return OnboardingState(currentIndex: currentIndex ?? this.currentIndex);
  }

  @override
  List<Object?> get props => [currentIndex];
}

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit() : super(const OnboardingState(currentIndex: 0));

  void changeIndex(int index) {
    emit(state.copyWith(currentIndex: index));
  }

  Future<void> navigation({
    required PageController pageController,
    required BuildContext context,
    bool isSkip = false,
  }) async {
    final bool isLoginBool = AuthHelper.getLoginBool();

    if (state.isLastPage || isSkip) {
      await OnboardingHelper.setOnboardingBool(true);

      if (context.mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (c) => !isLoginBool ? LoginScreen() : RootScreen(),
          ),
        );
      }
    } else {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }
}
