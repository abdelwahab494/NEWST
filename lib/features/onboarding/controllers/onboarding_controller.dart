import 'package:newst/imports.dart';

class OnboardingController extends ChangeNotifier {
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
    final bool isLoginBool = LoginHelper.getLoginBool();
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
