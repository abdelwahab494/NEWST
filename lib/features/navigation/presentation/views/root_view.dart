import 'package:newst/imports.dart';

class RootView extends StatelessWidget {
  const RootView({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: BlocBuilder<RootCubit, RootState>(
        builder: (context, state) {
          return Scaffold(
            body: state.screens[state.currentIndex],
            bottomNavigationBar: BottomNavigationBar(
              onTap: (value) => context.read<RootCubit>().changeIndex(value),
              currentIndex: state.currentIndex,
              type: BottomNavigationBarType.fixed,
              items: [
                navItem(state, AppAssets.iconsHome, "Home", 0),
                navItem(state, AppAssets.iconsSearch, "Search", 1),
                navItem(state, AppAssets.iconsBookmark, "Bookmark", 2),
                navItem(state, AppAssets.iconsProfile, "Profile", 3),
              ],
            ),
          );
        },
      ),
    );
  }

  BottomNavigationBarItem navItem(
    RootState state,
    String svg,
    String label,
    int index,
  ) {
    return BottomNavigationBarItem(
      icon: SvgPicture.asset(
        svg,
        colorFilter: ColorFilter.mode(
          state.isSelectedScreen(index) ? AppColors.primary : AppColors.text2,
          BlendMode.srcIn,
        ),
      ),
      label: label,
      tooltip: label,
    );
  }
}
