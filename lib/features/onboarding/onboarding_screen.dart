import 'package:newst/imports.dart';

class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({super.key});

  final PageController pageController = PageController();
  final List<OnboardingModel> screens = [
    OnboardingModel(
      image: "onboarding 1.png",
      title: "Trending News",
      description:
          "Stay in the loop with the biggest breaking stories in a stunning visual slider. Just swipe to explore what's trending right now!",
    ),
    OnboardingModel(
      image: "onboarding 2.png",
      title: "Pick What You Love",
      description:
          "No more endless scrolling! Tap into your favorite topics like Tech, Politics, or Sports and get personalized news in seconds",
    ),
    OnboardingModel(
      image: "onboarding 3.png",
      title: "Save It. Read It Later. Stay Smart.",
      description:
          "Found something interesting? Tap the bookmark and come back to it anytime. Never lose a great read again!",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => OnboardingController(),
      builder: (context, child) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: AppColors.bg1,
            actions: [
              Consumer<OnboardingController>(
                builder: (context, p, child) {
                  if (p.isLastPage) {
                    return SizedBox.shrink();
                  }
                  return TextButton(
                    onPressed: () => p.navigation(
                      pageController: pageController,
                      context: context,
                      isSkip: true,
                    ),
                    child: Text(
                      "Skip",
                    ),
                  );
                },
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
                    itemCount: 3,
                    onPageChanged: (value) =>
                        context.read<OnboardingController>().currentIndex =
                            value,
                    itemBuilder: (context, index) {
                      final OnboardingModel screen = screens[index];
                      return Column(
                        children: [
                          Gap(30),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset("assets/onboarding/${screen.image}"),
                              Gap(24),
                              Text(
                                screen.title,
                                style: AppFonts.time20bold(
                                  context,
                                ).copyWith(color: AppColors.text2),
                              ),
                              Gap(12),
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
                  child: Consumer<OnboardingController>(
                    builder: (context, p, child) {
                      return CustomIndicator(
                        currentIndex: p.currentIndex,
                        count: 3,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: Padding(
            padding: EdgeInsetsGeometry.fromLTRB(16, 5, 16, 35),
            child: Consumer<OnboardingController>(
              builder: (context, p, child) {
                return FilledButton(
                  onPressed: () => p.navigation(
                    pageController: pageController,
                    context: context,
                  ),
                  child: Text(p.isLastPage ? "Get Started" : "Next"),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
