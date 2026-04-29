import 'package:newst/imports.dart';

class OnboardingView extends StatelessWidget {
  OnboardingView({super.key});

  final PageController pageController = PageController();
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

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OnboardingCubit, OnboardingState>(
      listener: (context, state) {
        if (state is OnboardingNavigate) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => state.status.page),
          );
        }
      },
      buildWhen: (previous, current) => current is OnboardingInitial,
      builder: (context, state) {
        if (state is OnboardingInitial) {
          return Scaffold(
            appBar: AppBar(
              backgroundColor: AppColors.bg1,
              toolbarHeight: AppSizes.h60,
              actions: [
                if (!state.isLastPage)
                  TextButton(
                    onPressed: () =>
                        context.read<OnboardingCubit>().navigation(),
                    child: const Text("Skip"),
                  ),
              ],
            ),
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Expanded(
                    flex: 4,
                    child: PageView.builder(
                      controller: pageController,
                      itemCount: screens.length,
                      onPageChanged: (value) =>
                          context.read<OnboardingCubit>().changeIndex(value),
                      itemBuilder: (context, index) {
                        final OnboardingModel screen = screens[index];
                        return Column(
                          children: [
                            Gap(AppSizes.h30),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(screen.image),
                                Gap(AppSizes.h24),
                                Text(
                                  screen.title,
                                  style: AppFonts.time20bold(
                                    context,
                                  ).copyWith(color: AppColors.text2),
                                ),
                                Gap(AppSizes.h12),
                                Text(
                                  screen.description,
                                  style: AppFonts.time16regular(
                                    context,
                                  ).copyWith(color: AppColors.text3),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: CustomIndicator(
                      currentIndex: state.currentIndex,
                      count: screens.length,
                    ),
                  ),
                ],
              ),
            ),
            bottomNavigationBar: Padding(
              padding: EdgeInsetsGeometry.fromLTRB(
                AppSizes.w16,
                AppSizes.h5,
                AppSizes.w16,
                AppSizes.h35,
              ),
              child: FilledButton(
                onPressed: () => state.isLastPage
                    ? context.read<OnboardingCubit>().navigation()
                    : pageController.nextPage(
                        duration: Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      ),
                child: Text(state.isLastPage ? "Get Started" : "Next"),
              ),
            ),
          );
        }
        return SizedBox.shrink();
      },
    );
  }
}
