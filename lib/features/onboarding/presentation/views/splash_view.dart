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
    debugPrint("5- Splash initState");

    WidgetsBinding.instance.addPostFrameCallback((_) {
      debugPrint("6- Splash postFrame");
      context.read<OnboardingCubit>().starting();
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return BlocConsumer<OnboardingCubit, OnboardingState>(
      listener: (context, state) {
        debugPrint("13- Splash listener: $state");

        if (state is OnboardingNavigate) {
          debugPrint("14- Navigating to ${state.status}");
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (_) => BlocProvider.value(
                value: context.read<OnboardingCubit>(),
                child: state.status.page,
              ),
            ),
            (route) => false,
          );
        }

        if (state is OnboardingError) {
          debugPrint("14- Error: ${state.message}");
        }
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
