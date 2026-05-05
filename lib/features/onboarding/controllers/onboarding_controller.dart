import 'package:newst/imports.dart';

class OnboardingController extends ChangeNotifier with NotifyListnersMixin {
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
          builder: (c) => !isLoginBool ? LoginPage() : RootPage(),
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
