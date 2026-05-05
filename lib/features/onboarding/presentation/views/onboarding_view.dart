import 'package:newst/imports.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final PageController pageController = PageController();

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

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
                      itemCount: state.screens.length,
                      onPageChanged: (value) =>
                          context.read<OnboardingCubit>().changeIndex(value),
                      itemBuilder: (context, index) {
                        final OnboardingModel screen = state.screens[index];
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
                      count: state.screens.length,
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
