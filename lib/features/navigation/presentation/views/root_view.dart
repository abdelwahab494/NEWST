import 'package:newst/imports.dart';

class RootView extends StatelessWidget {
  const RootView({super.key});

  static const List<Widget> screens = [
    HomeScreen(),
    SearchScreen(),
    BookmarkScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: BlocBuilder<RootCubit, RootState>(
        builder: (context, state) {
          return Scaffold(
            body: IndexedStack(index: state.currentIndex, children: screens),
            bottomNavigationBar: BottomNavigationBar(
              onTap: (value) => context.read<RootCubit>().changeIndex(value),
              currentIndex: state.currentIndex,
              type: BottomNavigationBarType.fixed,
              showUnselectedLabels: false,
              items: [
                navItem(state, AppAssets.iconsHome, "Home"),
                navItem(state, AppAssets.iconsSearch, "Search"),
                navItem(state, AppAssets.iconsBookmark, "Bookmark"),
                navItem(state, AppAssets.iconsProfile, "Profile"),
              ],
            ),
          );
        },
      ),
    );
  }

  BottomNavigationBarItem navItem(RootState state, String svg, String label) {
    return BottomNavigationBarItem(
      icon: SvgPicture.asset(
        svg,
        colorFilter: ColorFilter.mode(
          state.isSelectedScreen(0) ? AppColors.primary : AppColors.text2,
          BlendMode.srcIn,
        ),
      ),
      label: label,
      tooltip: label,
    );
  }
}
