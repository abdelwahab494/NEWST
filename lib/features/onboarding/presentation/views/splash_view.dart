import 'package:newst/imports.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<OnboardingCubit>().starting();
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return BlocConsumer<OnboardingCubit, OnboardingState>(
      listener: (context, state) {
        if (state is OnboardingNavigate) {
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (_) => state.status.page),
            (route) => false,
          );
        }

        if (state is OnboardingError) {}
      },
      builder: (context, state) {
        return Scaffold(
          body: Container(
            width: size.width,
            height: size.height,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppAssets.splashBg),
                fit: BoxFit.fill,
              ),
            ),
          ),
        );
      },
    );
  }
}
