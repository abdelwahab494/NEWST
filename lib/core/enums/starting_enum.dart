import 'package:newst/imports.dart';

enum StartingEnum {
  onboarding,
  login,
  root;

  Widget get page {
    switch (this) {
      case StartingEnum.onboarding:
        return OnboardingPage();
      case StartingEnum.login:
        return LoginPage();
      case StartingEnum.root:
        return RootPage();
    }
  }
}
