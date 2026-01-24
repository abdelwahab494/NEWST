import 'package:newst/imports.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateAfterSplash();
  }

  Future<void> _navigateAfterSplash() async {
    final bool onboardingBool = OnboardingHelper.getOnboardingBool();
    final bool isLoginBool = LoginHelper.getLoginBool();
    await Future.delayed(Duration(seconds: 2));
    if (!mounted) return;
    Widget nextScreen;
    if (!onboardingBool) {
      nextScreen = OnboardingScreen();
    } else if (!isLoginBool) {
      nextScreen = LoginScreen();
    } else {
      nextScreen = RootScreen();
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (c) => nextScreen),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        width: size.width,
        height: size.height,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/splash/bg.png"),
            fit: BoxFit.fill,
          ),
        ),
      ),
    );
  }
}
